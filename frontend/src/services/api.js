const API_BASE_URL = (
  import.meta.env.VITE_API_BASE_URL || 'http://localhost:8000'
).replace(/\/+$/, '');

export async function createIncident(payload) {
  const response = await fetch(`${API_BASE_URL}/api/incidents/`, {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
    },
    body: JSON.stringify(payload),
  });

  if (!response.ok) {
    let errorMessage = `Request failed with status ${response.status}.`;
    try {
      const errorData = await response.json();
      if (typeof errorData?.detail === 'string') {
        errorMessage = errorData.detail;
      } else if (Array.isArray(errorData?.detail)) {
        errorMessage = errorData.detail
          .map((item) => item.msg || JSON.stringify(item))
          .join(', ');
      }
    } catch {
      // Keep the default HTTP status message if the body isn't JSON
    }
    throw new Error(errorMessage);
  }

  return response.json();
}
