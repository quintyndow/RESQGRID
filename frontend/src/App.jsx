import React, { useState, useRef } from 'react';
import { createIncident } from './services/api';

const INCIDENT_CATEGORIES = [
  { value: 'fire', label: 'Fire' },
  { value: 'medical_emergency', label: 'Medical Emergency' },
  { value: 'road_accident', label: 'Road Accident' },
  { value: 'natural_disaster', label: 'Natural Disaster' },
  { value: 'flood', label: 'Flood' },
  { value: 'other', label: 'Other' },
];

const MAX_IMAGE_SIZE_BYTES = 5 * 1024 * 1024; // 5 MB
const ALLOWED_IMAGE_TYPES = ['image/jpeg', 'image/png', 'image/webp'];

const INITIAL_FORM_STATE = {
  description: '',
  incident_type: '',
  latitude: '',
  longitude: '',
};

export default function App() {
  const [formData, setFormData] = useState(INITIAL_FORM_STATE);
  const [errors, setErrors] = useState({});

  // Optional local-only image state (NOT sent to the backend API yet)
  const [selectedImage, setSelectedImage] = useState(null);
  const [imagePreviewUrl, setImagePreviewUrl] = useState(null);
  const [imageError, setImageError] = useState('');
  const fileInputRef = useRef(null);

  // Submission states
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [submitError, setSubmitError] = useState('');
  const [submittedIncident, setSubmittedIncident] = useState(null);

  const handleChange = (e) => {
    const { name, value } = e.target;
    setFormData((prev) => ({ ...prev, [name]: value }));
    if (errors[name]) {
      setErrors((prev) => ({ ...prev, [name]: '' }));
    }
  };

  const handleImageChange = (e) => {
    const file = e.target.files?.[0];
    setImageError('');

    if (!file) {
      clearImage();
      return;
    }

    if (!ALLOWED_IMAGE_TYPES.includes(file.type)) {
      setImageError('Please select a JPG, PNG, or WebP image.');
      clearImage();
      return;
    }

    if (file.size > MAX_IMAGE_SIZE_BYTES) {
      setImageError('Image must be 5 MB or smaller.');
      clearImage();
      return;
    }

    if (imagePreviewUrl) {
      URL.revokeObjectURL(imagePreviewUrl);
    }

    setSelectedImage(file);
    setImagePreviewUrl(URL.createObjectURL(file));
  };

  const clearImage = () => {
    if (imagePreviewUrl) {
      URL.revokeObjectURL(imagePreviewUrl);
    }
    setSelectedImage(null);
    setImagePreviewUrl(null);
    if (fileInputRef.current) {
      fileInputRef.current.value = '';
    }
  };

  const validateForm = () => {
    const newErrors = {};
    const trimmedDesc = formData.description.trim();

    if (!trimmedDesc) {
      newErrors.description = 'Incident description is required.';
    } else if (trimmedDesc.length < 10) {
      newErrors.description = 'Description must be at least 10 characters.';
    } else if (trimmedDesc.length > 2000) {
      newErrors.description = 'Description must not exceed 2,000 characters.';
    }

    if (formData.latitude === '') {
      newErrors.latitude = 'Latitude is required.';
    } else {
      const lat = Number(formData.latitude);
      if (Number.isNaN(lat) || lat < -90 || lat > 90) {
        newErrors.latitude = 'Latitude must be between -90 and 90.';
      }
    }

    if (formData.longitude === '') {
      newErrors.longitude = 'Longitude is required.';
    } else {
      const lng = Number(formData.longitude);
      if (Number.isNaN(lng) || lng < -180 || lng > 180) {
        newErrors.longitude = 'Longitude must be between -180 and 180.';
      }
    }

    setErrors(newErrors);
    return Object.keys(newErrors).length === 0;
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setSubmitError('');
    setSubmittedIncident(null);

    if (!validateForm()) {
      return;
    }

    const payload = {
      description: formData.description.trim(),
      latitude: Number(formData.latitude),
      longitude: Number(formData.longitude),
    };

    if (formData.incident_type) {
      payload.incident_type = formData.incident_type;
    }

    setIsSubmitting(true);
    try {
      const data = await createIncident(payload);
      setSubmittedIncident(data);
    } catch (err) {
      setSubmitError(
        err instanceof Error
          ? err.message
          : 'Unable to submit the report. Please check your connection and try again.'
      );
    } finally {
      setIsSubmitting(false);
    }
  };

  const handleReset = () => {
    setFormData(INITIAL_FORM_STATE);
    setErrors({});
    setSubmitError('');
    setSubmittedIncident(null);
    setImageError('');
    clearImage();
  };

  return (
    <div className="min-h-screen bg-slate-50 text-slate-900">
      {/* Header / Branding */}
      <header className="bg-slate-900 text-white shadow-sm">
        <div className="mx-auto flex max-w-3xl items-center justify-between px-4 py-4 sm:px-6">
          <div className="flex items-center gap-3">
            <div className="flex h-9 w-9 items-center justify-center rounded-lg bg-red-600 font-bold text-white">
              R
            </div>
            <div>
              <h1 className="text-lg font-bold tracking-wide">RESQGRID</h1>
              <p className="text-xs text-slate-300">
                Emergency Response Coordination System
              </p>
            </div>
          </div>
          <span className="rounded-full bg-amber-500/20 px-3 py-1 text-xs font-medium text-amber-300">
            Hackathon Prototype
          </span>
        </div>
      </header>

      {/* Main Content */}
      <main className="mx-auto max-w-3xl px-4 py-8 sm:px-6">
        <div className="rounded-xl border border-slate-200 bg-white p-6 shadow-sm sm:p-8">
          <div className="mb-6 border-b border-slate-100 pb-4">
            <h2 className="text-2xl font-bold text-slate-900">
              Report an Emergency Incident
            </h2>
            <p className="mt-1 text-sm text-slate-600">
              Provide accurate details and coordinates so responders can review
              and verify the incident. For real emergencies, always contact your
              local emergency services.
            </p>
          </div>

          {/* Success Message */}
          {submittedIncident && (
            <div
              role="status"
              className="mb-6 rounded-lg border border-emerald-200 bg-emerald-50 p-4 text-emerald-900"
            >
              <h3 className="text-sm font-semibold">
                Incident report submitted successfully
              </h3>
              <dl className="mt-2 grid grid-cols-1 gap-1 text-sm sm:grid-cols-2">
                <div>
                  <dt className="font-medium text-emerald-800">Incident ID</dt>
                  <dd className="font-mono">{submittedIncident.incident_id}</dd>
                </div>
                <div>
                  <dt className="font-medium text-emerald-800">Status</dt>
                  <dd className="capitalize">{submittedIncident.status}</dd>
                </div>
              </dl>
              {selectedImage && (
                <p className="mt-2 text-xs text-emerald-800">
                  Note: Your selected image was previewed locally only and was
                  not uploaded because the backend API does not yet support
                  image uploads.
                </p>
              )}
            </div>
          )}

          {/* Error Message */}
          {submitError && (
            <div
              role="alert"
              className="mb-6 rounded-lg border border-red-200 bg-red-50 p-4 text-sm text-red-800"
            >
              <strong className="font-semibold">Submission failed: </strong>
              {submitError}
            </div>
          )}

          <form onSubmit={handleSubmit} noValidate className="space-y-6">
            {/* Incident Description */}
            <div>
              <label
                htmlFor="description"
                className="mb-1.5 block text-sm font-medium text-slate-800"
              >
                Incident Description <span className="text-red-600">*</span>
              </label>
              <textarea
                id="description"
                name="description"
                rows={4}
                value={formData.description}
                onChange={handleChange}
                placeholder="Describe what happened, any visible hazards, and whether people need immediate assistance..."
                aria-invalid={Boolean(errors.description)}
                aria-describedby={
                  errors.description ? 'description-error' : 'description-help'
                }
                className={`w-full rounded-lg border px-3 py-2 text-sm shadow-sm focus:outline-none focus:ring-2 ${
                  errors.description
                    ? 'border-red-400 focus:border-red-500 focus:ring-red-200'
                    : 'border-slate-300 focus:border-slate-500 focus:ring-slate-200'
                }`}
              />
              <div className="mt-1 flex items-center justify-between text-xs">
                {errors.description ? (
                  <p id="description-error" className="text-red-600">
                    {errors.description}
                  </p>
                ) : (
                  <p id="description-help" className="text-slate-500">
                    Minimum 10 characters, maximum 2,000 characters.
                  </p>
                )}
                <span className="text-slate-500">
                  {formData.description.length} / 2000
                </span>
              </div>
            </div>

            {/* Incident Category */}
            <div>
              <label
                htmlFor="incident_type"
                className="mb-1.5 block text-sm font-medium text-slate-800"
              >
                Incident Category
              </label>
              <select
                id="incident_type"
                name="incident_type"
                value={formData.incident_type}
                onChange={handleChange}
                className="w-full rounded-lg border border-slate-300 bg-white px-3 py-2 text-sm shadow-sm focus:border-slate-500 focus:outline-none focus:ring-2 focus:ring-slate-200"
              >
                <option value="">Select a category (optional)</option>
                {INCIDENT_CATEGORIES.map((category) => (
                  <option key={category.value} value={category.value}>
                    {category.label}
                  </option>
                ))}
              </select>
            </div>

            {/* Location Coordinates */}
            <fieldset className="rounded-lg border border-slate-200 bg-slate-50 p-4">
              <legend className="px-1 text-sm font-medium text-slate-800">
                Incident Location <span className="text-red-600">*</span>
              </legend>
              <div className="mt-1 grid grid-cols-1 gap-4 sm:grid-cols-2">
                <div>
                  <label
                    htmlFor="latitude"
                    className="mb-1 block text-xs font-medium text-slate-700"
                  >
                    Latitude (-90 to 90)
                  </label>
                  <input
                    id="latitude"
                    name="latitude"
                    type="number"
                    step="any"
                    value={formData.latitude}
                    onChange={handleChange}
                    placeholder="e.g., 31.1048"
                    aria-invalid={Boolean(errors.latitude)}
                    aria-describedby={
                      errors.latitude ? 'latitude-error' : undefined
                    }
                    className={`w-full rounded-lg border bg-white px-3 py-2 text-sm shadow-sm focus:outline-none focus:ring-2 ${
                      errors.latitude
                        ? 'border-red-400 focus:border-red-500 focus:ring-red-200'
                        : 'border-slate-300 focus:border-slate-500 focus:ring-slate-200'
                    }`}
                  />
                  {errors.latitude && (
                    <p
                      id="latitude-error"
                      className="mt-1 text-xs text-red-600"
                    >
                      {errors.latitude}
                    </p>
                  )}
                </div>

                <div>
                  <label
                    htmlFor="longitude"
                    className="mb-1 block text-xs font-medium text-slate-700"
                  >
                    Longitude (-180 to 180)
                  </label>
                  <input
                    id="longitude"
                    name="longitude"
                    type="number"
                    step="any"
                    value={formData.longitude}
                    onChange={handleChange}
                    placeholder="e.g., 77.1734"
                    aria-invalid={Boolean(errors.longitude)}
                    aria-describedby={
                      errors.longitude ? 'longitude-error' : undefined
                    }
                    className={`w-full rounded-lg border bg-white px-3 py-2 text-sm shadow-sm focus:outline-none focus:ring-2 ${
                      errors.longitude
                        ? 'border-red-400 focus:border-red-500 focus:ring-red-200'
                        : 'border-slate-300 focus:border-slate-500 focus:ring-slate-200'
                    }`}
                  />
                  {errors.longitude && (
                    <p
                      id="longitude-error"
                      className="mt-1 text-xs text-red-600"
                    >
                      {errors.longitude}
                    </p>
                  )}
                </div>
              </div>
            </fieldset>

            {/* Optional Image Upload (Local Preview Only) */}
            <div>
              <label
                htmlFor="incident-image"
                className="mb-1.5 block text-sm font-medium text-slate-800"
              >
                Attach Image (Optional — Preview Only)
              </label>
              <input
                ref={fileInputRef}
                id="incident-image"
                type="file"
                accept="image/jpeg,image/png,image/webp"
                onChange={handleImageChange}
                className="block w-full text-sm text-slate-600 file:mr-4 file:rounded-lg file:border-0 file:bg-slate-200 file:px-4 file:py-2 file:text-sm file:font-medium file:text-slate-800 hover:file:bg-slate-300"
              />
              <p className="mt-1 text-xs text-slate-500">
                JPG, PNG, or WebP up to 5 MB. Image upload is not yet supported
                by the backend API—this selection stays in your browser only.
              </p>
              {imageError && (
                <p className="mt-1 text-xs text-red-600">{imageError}</p>
              )}

              {imagePreviewUrl && selectedImage && (
                <div className="mt-3 rounded-lg border border-slate-200 bg-slate-50 p-3">
                  <div className="flex items-start justify-between gap-3">
                    <div className="flex items-center gap-3">
                      <img
                        src={imagePreviewUrl}
                        alt="Selected incident preview"
                        className="h-20 w-20 rounded-md border border-slate-200 object-cover"
                      />
                      <div className="text-xs text-slate-700">
                        <p className="font-medium">{selectedImage.name}</p>
                        <p className="text-slate-500">
                          {(selectedImage.size / 1024).toFixed(1)} KB (local
                          preview only)
                        </p>
                      </div>
                    </div>
                    <button
                      type="button"
                      onClick={clearImage}
                      className="rounded-md px-2 py-1 text-xs font-medium text-red-600 hover:bg-red-50"
                    >
                      Remove
                    </button>
                  </div>
                </div>
              )}
            </div>

            {/* Action Buttons */}
            <div className="flex flex-col-reverse gap-3 pt-2 sm:flex-row sm:justify-end">
              <button
                type="button"
                onClick={handleReset}
                disabled={isSubmitting}
                className="rounded-lg border border-slate-300 bg-white px-5 py-2.5 text-sm font-medium text-slate-700 hover:bg-slate-50 disabled:opacity-50"
              >
                Clear Form
              </button>
              <button
                type="submit"
                disabled={isSubmitting}
                className="rounded-lg bg-red-600 px-6 py-2.5 text-sm font-semibold text-white shadow-sm hover:bg-red-700 focus:outline-none focus:ring-2 focus:ring-red-300 disabled:cursor-not-allowed disabled:opacity-60"
              >
                {isSubmitting ? 'Submitting Report...' : 'Submit Report'}
              </button>
            </div>
          </form>
        </div>

        <p className="mt-6 text-center text-xs text-slate-500">
          AI recommendations assist human review only; verification and dispatch
          decisions are made by authorized responders.
        </p>
      </main>
    </div>
  );
}
