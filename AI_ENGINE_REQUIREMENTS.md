# RESQGRID - AI Engine Requirements

## 1. Project Overview

RESQGRID is an AI-powered emergency response and management system designed to help identify, classify, and manage emergency incidents reported by citizens.

The AI Engine analyzes citizen reports, identifies emergency categories, assigns priority levels, detects potentially duplicate reports, and generates short summaries for emergency responders.

It uses NLP, Semantic Similarity, and Large Language Models to make emergency report handling more organized and efficient.

## 2. Emergency Categories

RESQGRID's AI Engine will recognize and classify emergency reports into the following categories based on the information provided by citizens.

### 2.1 Medical Emergency

This category includes situations involving sudden illness, serious injuries, heart attacks, unconsciousness, breathing difficulties, and other medical conditions that require immediate medical attention. The AI will identify medical-related keywords and understand the context of the reported situation.

2.2 Fire Emergency

This category includes incidents involving fires in houses, buildings, vehicles, forests, and other locations. It also covers reports of smoke, spreading flames, and fire-related dangers. The AI will identify fire-related descriptions and assess the reported level of danger.

2.3 Road Accident

This category includes road incidents such as car collisions, bike accidents, truck accidents, and pedestrian accidents. The AI will identify accident-related information, including the vehicles involved, reported injuries, and possible danger to people nearby.

2.4 Crime / Security

This category includes incidents such as theft, robbery, assault, physical violence, suspicious activities, and threats to public safety. The AI will identify reports describing criminal activities or situations that may require security or police assistance.

2.5 Natural Disaster

This category includes natural events such as floods, earthquakes, landslides, storms, and heavy rainfall-related damage. The AI will identify disaster-related reports and recognize information about affected areas, possible damage, and threats to people.

2.6 Rescue Emergency

This category includes situations where people are trapped, stranded, stuck, or unable to reach a safe location. Examples include people trapped inside collapsed buildings, individuals stuck in flooded areas, and people requiring rescue assistance. The AI will identify descriptions indicating that someone needs physical rescue.

2.7 Infrastructure Emergency

This category includes dangerous infrastructure-related problems such as gas leakage, fallen electric poles, exposed electrical wires, damaged roads, and water pipeline damage. The AI will identify reports describing infrastructure failures that may create risks for the public.

2.8 Other / Unknown

This category is used for reports that do not clearly match any of the defined emergency categories or contain insufficient information for accurate classification. The AI will mark such reports as unknown and request additional details when necessary, instead of making an incorrect prediction.


## 3. Information Required from Citizen Reports

The AI Engine of RESQGRID requires important information from citizen reports to understand emergency situations, classify incidents, and help emergency responders make informed decisions.

The following information fields will be considered:

### 3.1 Emergency Description
The original text message submitted by the citizen describing the incident. It helps the AI understand what has happened.

### 3.2 Emergency Category
The category predicted by the AI, such as Medical Emergency, Fire Emergency, Road Accident, or Natural Disaster.

### 3.3 Location
The geographical location where the incident occurred. It can be provided through manual address entry or GPS coordinates.

### 3.4 Date and Time
The date and time when the incident occurred or was reported. This helps responders understand the timeline of the emergency.

### 3.5 Number of People Affected
The reported number of people involved or affected by the incident. This information helps estimate the scale of the emergency.

### 3.6 Injury Details
Information about reported injuries, unconscious individuals, or other medical conditions. This helps assess the possible severity of the situation.

### 3.7 Immediate Danger
Information about ongoing threats, such as spreading fire, gas leakage, flooding, or people trapped in dangerous locations.

### 3.8 Additional Details
Other relevant information provided by the citizen, such as damaged buildings, blocked roads, nearby hazards, or special rescue requirements.

### 3.9 Reporter Contact Information
Contact details provided during report submission so that emergency responders can request additional information or verify the incident.

### 3.10 Priority Level
The urgency level assigned by the AI based on the reported severity, immediate danger, injuries, and number of people affected.

## 4. Emergency Classification Logic

The RESQGRID AI Engine will use Natural Language Processing (NLP) and text classification techniques to identify the type of emergency described in citizen reports.

The classification process will consist of the following stages:

### 4.1 Citizen Report Input
The process begins when a citizen submits a text-based emergency report through the RESQGRID application. The report may contain information about the incident, location, injuries, and immediate danger.

### 4.2 Text Preprocessing
The submitted text will be prepared for analysis through preprocessing techniques such as removing unnecessary spaces, handling spelling variations, and normalizing text. The original report will be preserved to avoid losing important information.

### 4.3 NLP Analysis
The AI will analyze the words, context, and meaning of the report to understand the situation. It will identify relevant emergency-related expressions and distinguish between different types of incidents.

### 4.4 Emergency Category Prediction
Based on the text analysis, the classification model will predict the most suitable emergency category from the predefined categories supported by RESQGRID.

The system should consider the complete meaning of the report rather than relying only on individual keywords.

### 4.5 Classification Output
After processing the report, the AI will generate a structured output containing the predicted emergency category, available incident details, and a confidence score if supported by the selected model.

### 4.6 Single-label and Multi-label Classification
RESQGRID may use a primary emergency category along with optional secondary categories to represent incidents involving multiple emergency situations.

For example, a building collapse caused by an earthquake may be classified primarily as a Natural Disaster, with Rescue Emergency as a secondary category.

### 4.7 Uncertain Classification
If the report does not contain enough information or the model has low confidence in its prediction, the system should mark the classification as uncertain and request additional information or human verification instead of making an unreliable prediction.

## 5. Priority Classification

RESQGRID's AI Engine will assign a priority level to each emergency report based on the severity of the incident, immediate danger, reported injuries, and the number of people affected.

The system will use four priority levels: Critical, High, Medium, and Low.

<img width="855" height="576" alt="image" src="https://github.com/user-attachments/assets/4cbda324-c292-4a67-b151-09f8f4c85251" />


### 5.1 Critical Priority (P1)

Critical priority is assigned to emergencies involving an immediate threat to human life or situations requiring an urgent emergency response.

Examples:
- People trapped inside a burning building.
- A person unconscious after a serious accident.
- Building collapse with people trapped inside.
- Severe medical emergencies involving an immediate threat to life.

### 5.2 High Priority (P2)

High priority is assigned to serious emergencies that require urgent attention but do not have a confirmed immediate life-threatening condition.

Examples:
- Road accidents involving serious reported injuries.
- Fire spreading in an unoccupied building.
- Landslides threatening nearby residential areas.
- Serious infrastructure failures creating significant public safety risks.

### 5.3 Medium Priority (P3)

Medium priority is assigned to incidents that require assistance or attention but have no identified immediate threat to human life.

Examples:
- Minor road accidents without reported serious injuries.
- Waterlogging affecting traffic movement.
- Fallen trees blocking roads without reported injuries.
- Localized infrastructure damage without immediate danger.

### 5.4 Low Priority (P4)

Low priority is assigned to non-urgent incidents that require attention but do not currently present an immediate safety threat.

Examples:
- Minor road damage.
- Potholes on roads.
- Small obstructions in public areas.
- Non-urgent infrastructure complaints.

### 5.5 Factors Affecting Priority Assignment

The AI Engine will consider the following factors while assigning priority:

- Severity of reported injuries.
- Presence of immediate danger to human life.
- Number of people affected.
- Whether the emergency is ongoing or worsening.
- Presence of trapped or stranded individuals.
- Vulnerability of affected individuals, including children and elderly people.

### 5.6 Priority Assignment Rules

1. Emergency priority should be determined by the severity of the situation rather than the emergency category alone.
2. Reports indicating an immediate threat to human life should be flagged for urgent human verification.
3. Missing information should not automatically result in a Low priority classification.
4. Multiple affected individuals or worsening conditions may increase the priority level.
5. Priority levels should be updated when new information becomes available.
6. Uncertain or conflicting reports should be flagged for human review instead of receiving an unreliable priority assignment.

## 6. Sample Emergency Reports

This section contains 10 sample citizen emergency reports to demonstrate how the RESQGRID AI Engine will classify incidents and assign priority levels based on the reported information.

### Report 1: Medical Emergency

**Original Citizen Message:**

"My father suddenly collapsed at home and is not responding. He is not breathing normally."

**Predicted Emergency Category:** Medical Emergency

**Priority Level:** Critical (P1)

**Reason for Classification:**

The report describes a person who has collapsed and is experiencing abnormal breathing. These symptoms may indicate a life-threatening medical emergency requiring immediate medical attention.

### Report 2: Fire Emergency

**Original Citizen Message:**

"There is a fire in an empty warehouse near the market. The flames are spreading towards nearby buildings."

**Predicted Emergency Category:** Fire Emergency

**Priority Level:** High (P2)

**Reason for Classification:**

The report describes an ongoing fire that is spreading towards nearby buildings. Although no people are reported to be trapped, the spreading fire creates a serious safety risk.

### Report 3: Road Accident

**Original Citizen Message:**

"A car collided with a motorcycle near the bus stand. The motorcycle rider has a serious leg injury."

**Predicted Emergency Category:** Road Accident

**Priority Level:** High (P2)

**Reason for Classification:**

The report describes a vehicle collision involving a seriously injured person. The situation requires urgent medical and emergency assistance.

### Report 4: Road Accident

**Original Citizen Message:**

"Two cars have slightly collided near the shopping complex. No injuries have been reported, but traffic is blocked."

**Predicted Emergency Category:** Road Accident

**Priority Level:** Medium (P3)

**Reason for Classification:**

The report describes a minor road accident without reported injuries. However, the blocked road requires attention to restore traffic movement and prevent further problems.

### Report 5: Crime / Security

**Original Citizen Message:**

"Someone is physically attacking another person outside the shopping centre. People nearby are asking for help."

**Predicted Emergency Category:** Crime / Security

**Priority Level:** High (P2)

**Reason for Classification:**

The report describes an ongoing physical assault that may put someone's safety at risk. Urgent police assistance and verification are required.

### Report 6: Natural Disaster

**Original Citizen Message:**

"Heavy rainfall has caused flooding in our locality. Water is entering several houses and families are affected."

**Predicted Emergency Category:** Natural Disaster

**Priority Level:** High (P2)

**Reason for Classification:**

The report describes flooding affecting multiple houses and families. The situation may worsen and requires urgent disaster response and assessment.

### Report 7: Rescue Emergency

**Original Citizen Message:**

"A child is trapped inside a lift in our apartment building. The lift doors are not opening."

**Predicted Emergency Category:** Rescue Emergency

**Priority Level:** High (P2)

**Reason for Classification:**

The report describes a child trapped inside a lift and unable to exit independently. Rescue assistance is required, and the child's condition should be checked.

### Report 8: Infrastructure Emergency

**Original Citizen Message:**

"An electric wire has fallen onto a wet road near the school. People are still walking nearby."

**Predicted Emergency Category:** Infrastructure Emergency

**Priority Level:** High (P2)

**Reason for Classification:**

The report describes a fallen electrical wire in a public area where people may come into contact with it. This creates a serious risk of electric shock and requires urgent attention.

### Report 9: Medical Emergency

**Original Citizen Message:**

"A person near the railway station is experiencing severe chest pain and difficulty breathing."

**Predicted Emergency Category:** Medical Emergency

**Priority Level:** Critical (P1)

**Reason for Classification:**

The report describes severe chest pain and breathing difficulty, which may indicate a life-threatening medical condition. Immediate medical assessment is required.

### Report 10: Other / Unknown

**Original Citizen Message:**

"There is a loud explosion-like sound near the industrial area, and I can see smoke. I don't know what happened."

**Predicted Emergency Category:** Other / Unknown (Pending Verification)

**Priority Level:** High (P2), provisional

**Reason for Classification:**

The report does not provide enough information to identify the exact type of incident. However, the reported loud sound and visible smoke may indicate a dangerous situation. The incident should be flagged for urgent human verification rather than assigning an unsupported emergency category.


## 7. NLP-based Text Classification

<img width="1242" height="775" alt="image" src="https://github.com/user-attachments/assets/98678242-c057-43f0-b5cb-6d6a0c16a624" />


### 7.1 Introduction to NLP

Natural Language Processing (NLP) is a branch of Artificial Intelligence that enables computers to understand, process, and analyze human language.

In RESQGRID, NLP will be used to understand citizen emergency reports and identify the type of incident described in the submitted messages.

### 7.2 Text Classification

Text Classification is an NLP technique used to assign predefined categories to text based on its content and meaning.

In RESQGRID, text classification will help identify emergency categories such as Medical Emergency, Fire Emergency, Road Accident, Crime / Security, Natural Disaster, Rescue Emergency, and Infrastructure Emergency.

### 7.3 Working Process

The NLP-based classification process will involve the following stages:

1. **Text Input:** The system receives an emergency message submitted by a citizen.
2. **Text Preprocessing:** The message is prepared for analysis through normalization and handling of spelling variations.
3. **Feature Extraction:** The text is converted into numerical representations that can be processed by a machine learning model.
4. **Classification:** The model analyzes the text and predicts the most suitable emergency category.
5. **Output Generation:** The system produces the predicted category along with a confidence score when supported by the selected model.

### 7.4 NLP Techniques

The following techniques may be considered for RESQGRID:

- **Tokenization:** Dividing text into smaller units such as words or tokens.
- **TF-IDF:** Assigning numerical importance to words based on their frequency and distribution across documents.
- **Word Embeddings:** Representing words as numerical vectors that capture aspects of their meaning.
- **Transformer-based Models:** Using contextual language representations to understand the meaning of emergency reports.

### 7.5 Possible Classification Approaches

RESQGRID may explore different classification approaches:

- **Rule-based Classification:** Uses predefined keywords and rules to identify emergency categories.
- **Machine Learning Classification:** Learns patterns from labelled emergency reports to predict categories.
- **Deep Learning Classification:** Uses neural networks to identify complex patterns in text.
- **Transformer-based Classification:** Uses context-aware language models to understand messages and classify them into predefined categories.

### 7.6 Advantages of NLP

- Automates the classification of citizen emergency reports.
- Helps process large numbers of text-based reports.
- Reduces the need for manual categorization.
- Helps organize emergency information for responders.
- Can be adapted to understand different types of emergency descriptions.

### 7.7 Limitations of NLP

- May misunderstand unclear or incomplete messages.
- Spelling mistakes and regional language variations may affect classification accuracy.
- Words with different meanings can create confusion.
- Incorrect classification may affect emergency response decisions.
- The model requires suitable training data and proper evaluation to achieve reliable performance.

### 7.8 Proposed Use in RESQGRID

RESQGRID will explore NLP-based text classification to automatically identify emergency categories from citizen reports. Transformer-based models and traditional machine learning approaches may be evaluated to determine which approach provides suitable classification accuracy and performance.

The system should also identify uncertain predictions and send them for human verification instead of relying on potentially incorrect classifications.

## 8. Semantic Similarity for Duplicate Detection

### 8.1 Introduction

Semantic similarity is an NLP technique used to identify how closely two text reports are related in meaning. In RESQGRID, it can help detect duplicate emergency reports submitted by different citizens.

For example, one citizen may report "A car accident happened near City Hospital", while another may report "A vehicle crashed close to the hospital". Although the wording is different, both reports may describe the same incident.

### 8.2 Sentence Embeddings

Sentence embeddings are numerical representations of sentences that capture their semantic meaning. They allow the system to compare reports based on meaning rather than only matching exact words.

RESQGRID can explore sentence embedding models such as Sentence-BERT (SBERT) to convert citizen reports into numerical vectors.

### 8.3 Cosine Similarity

Cosine similarity is a mathematical method used to measure the similarity between two vectors. It can be applied to sentence embeddings to identify reports with similar meanings.

A higher cosine similarity score indicates that two text representations are more similar. However, a high score does not guarantee that both reports describe the same real-world incident.

### 8.4 Duplicate Detection Process

The proposed duplicate detection process includes:

1. Receive a new citizen emergency report.
2. Generate a sentence embedding from the report.
3. Compare the embedding with existing emergency reports.
4. Calculate semantic similarity using cosine similarity.
5. Compare additional information such as location, time and emergency category.
6. Flag reports that may describe the same incident.
7. Send possible duplicates for verification before merging them.

### 8.5 Additional Factors for Duplicate Detection

RESQGRID should consider multiple factors before identifying duplicate reports:

- **Text similarity:** Similarity between the meanings of the reports.
- **Location:** Whether the reports refer to the same or nearby location.
- **Time:** Whether the reports were submitted within a relevant time period.
- **Emergency category:** Whether the reports describe similar emergency types.

Using these factors together can improve duplicate detection accuracy.

### 8.6 Recommended Technologies

The following technologies can be explored for implementation:

- **Sentence Transformers:** To generate sentence embeddings.
- **Sentence-BERT (SBERT):** To understand the semantic meaning of reports.
- **Cosine Similarity:** To compare sentence embeddings.
- **Vector Database:** To store embeddings and retrieve similar reports efficiently.

### 8.7 Advantages and Limitations

**Advantages:**
- Helps identify repeated emergency reports.
- Reduces unnecessary duplicate incident records.
- Improves organization of emergency information.
- Helps responders understand reports related to the same incident.

**Limitations:**
- Similar reports may describe different incidents.
- Incorrect location or time information can affect detection.
- A similarity score alone cannot confirm that reports are duplicates.
- The system may miss duplicate reports written in very different ways.

### 8.8 Safety and Verification

The similarity threshold should be evaluated using representative data instead of assuming a universal value. RESQGRID should flag possible duplicates for verification and should not automatically merge reports based only on semantic similarity.

The final decision to merge incident records should follow the system's verification process.

## 9. LLM-based Incident Summarization

### 9.1 Introduction

LLM stands for Large Language Model. It is an artificial intelligence model designed to understand and generate human language.

In RESQGRID, LLM-based summarization can be used to convert long and unstructured citizen emergency reports into short, clear and meaningful summaries for emergency responders.

### 9.2 Purpose of Incident Summarization

Citizens may submit emergency reports containing lengthy descriptions, unnecessary details or unclear sentences. Reading multiple long reports can take time.

An LLM can help by identifying the important information and generating a concise summary. This can help responders understand the situation more efficiently.

### 9.3 Summarization Process

The proposed summarization process includes the following steps:

1. **Report Input:** Receive the original emergency description submitted by a citizen.
2. **Text Processing:** Analyze the report to understand its meaning and context.
3. **Information Extraction:** Identify important details such as emergency type, location, injuries, people affected and immediate danger.
4. **Summary Generation:** Generate a short and structured summary of the incident.
5. **Verification:** Compare the generated summary with the original report to identify missing or incorrect information.

### 9.4 Information Included in the Summary

The generated incident summary should include:

- Emergency category or incident type.
- Location of the incident, if provided.
- Number of people affected, if known.
- Injury details, if reported.
- Immediate dangers or safety threats.
- Additional relevant information such as blocked roads or property damage.

Missing information should be marked as unknown or not provided instead of being generated by the AI.

### 9.5 Benefits of LLM-based Summarization

- Reduces the time required to read lengthy emergency reports.
- Converts unstructured information into clear and understandable summaries.
- Highlights important emergency details.
- Helps responders review multiple reports efficiently.
- Supports better organization of emergency information.

### 9.6 Limitations and Safety Concerns

LLMs may sometimes generate incorrect information or details that were not included in the original report. This problem is known as AI hallucination.

To reduce these risks, RESQGRID should:

- Preserve the original citizen report.
- Avoid generating unsupported information.
- Clearly identify missing or uncertain details.
- Verify generated summaries against the original report.
- Allow authorized human responders to review important summaries.
- Prevent the AI from making final emergency-response decisions independently.

### 9.7 Recommended Technologies

The following technologies can be explored for implementing incident summarization:

- **GPT Models:** For understanding reports and generating summaries.
- **Gemini:** An alternative large language model for text summarization.
- **Llama:** An open-weight language model that can be explored for deployment options.
- **Prompt Engineering:** To guide the model to generate concise and structured summaries.
- **Python:** To integrate the selected LLM with the RESQGRID backend.

The final technology should be selected after evaluating accuracy, cost, response time, privacy and deployment requirements.

## 10. Recommended AI Architecture
<img width="842" height="758" alt="image" src="https://github.com/user-attachments/assets/de919f2e-97f4-4ca1-8bdd-b1a19dfd07f9" />


### 10.1 Introduction

The AI architecture of RESQGRID defines how different artificial intelligence components work together to process citizen emergency reports. It combines NLP-based classification, priority assessment, semantic similarity and LLM-based summarization into a unified workflow.

The main objective is to analyze emergency reports efficiently and provide structured information to emergency responders.

### 10.2 Main Components

The proposed AI architecture consists of the following components:

**1. Input Processing Module**

- Receives emergency reports submitted by citizens.
- Collects available information such as description, location and time.
- Preprocesses the text before further analysis.
- Preserves the original report.

**2. NLP-based Text Classification Module**

- Analyzes the meaning and context of citizen reports.
- Predicts the appropriate emergency category.
- Supports classification into categories such as medical, fire, road accident and natural disaster.
- Flags uncertain reports for further review.

**3. Priority Classification Module**

- Evaluates the urgency of an emergency.
- Considers injury severity, immediate danger and the number of people affected.
- Suggests a preliminary priority level from P1 to P4.
- Allows authorized responders to review the suggested priority.

**4. Duplicate Detection Module**

- Generates sentence embeddings from emergency descriptions.
- Compares new reports with existing reports using semantic similarity.
- Considers location, time and emergency category.
- Identifies and flags possible duplicate reports for verification.

**5. LLM-based Summarization Module**

- Analyzes lengthy emergency descriptions.
- Extracts important incident information.
- Generates short and structured summaries.
- Avoids adding information that is not present in the original report.

**6. Human Verification Module**

- Allows authorized responders to review AI-generated results.
- Handles uncertain or conflicting classifications.
- Supports verification before important incident records are updated or merged.

### 10.3 Proposed System Workflow

The proposed workflow is as follows:

1. A citizen submits an emergency report.
2. The input processing module receives and prepares the report.
3. The NLP classification module predicts the emergency category.
4. The priority classification module suggests the urgency level.
5. The duplicate detection module checks for similar existing reports.
6. The summarization module generates a concise incident summary.
7. The results are presented for human verification when required.
8. Verified incident information is stored in the incident management system and made available to authorized responders.

### 10.4 Recommended Technology Stack

The following technologies can be explored for implementation:

- **Python:** Main programming language for AI development.
- **Scikit-learn:** For traditional machine learning-based text classification.
- **Hugging Face Transformers:** For exploring transformer-based NLP models.
- **Sentence Transformers:** For generating sentence embeddings.
- **Cosine Similarity:** For comparing semantic representations.
- **GPT, Gemini or Llama:** Possible models for incident summarization.
- **Flask or FastAPI:** For backend integration.
- **MySQL or PostgreSQL:** For storing incident information.
- **Vector Database:** For storing and searching sentence embeddings.

The final technology stack should be selected after evaluating accuracy, cost, privacy, scalability and available computing resources.

### 10.5 Important Architecture Requirements

The proposed architecture should follow these requirements:

- **Modularity:** Each AI component should be developed as an independent module.
- **Scalability:** The system should support increasing numbers of emergency reports.
- **Reliability:** The system should handle incomplete, unclear and incorrect information.
- **Privacy and Security:** Citizen information should be protected from unauthorized access.
- **Human Oversight:** Important AI-generated results should be available for human review.
- **Maintainability:** Individual modules and models should be easy to update and improve.

### 10.6 Expected Outcome

The proposed AI architecture will provide an organized workflow for processing emergency reports. By combining classification, priority assessment, duplicate detection and incident summarization, RESQGRID aims to help emergency responders understand and manage reported incidents more efficiently.

This architecture represents a proposed design and requires implementation and testing before its performance can be evaluated.

## 11. Limitations, Safety and Human Verification

### 11.1 Limitations of AI

Although AI can improve emergency report processing, it has certain limitations:

**1. Incorrect Classification**

AI may assign an incorrect emergency category when a report contains unclear or overlapping information.

**2. Incomplete Information**

Citizens may submit reports without providing important details such as location, injury information or the number of people affected.

**3. AI Hallucination**

Large Language Models may generate incorrect information or details that are not present in the original citizen report.

**4. Duplicate Detection Errors**

Two similar reports may describe different incidents, while reports describing the same incident may use different words.

**5. Language and Spelling Issues**

Regional languages, spelling mistakes, Hinglish and unclear descriptions may affect the accuracy of AI predictions.

**6. Incorrect Priority Assessment**

AI may underestimate or overestimate the seriousness of an emergency, which can affect the suggested priority level.

### 11.2 Safety Measures

To improve the reliability and safety of RESQGRID, the following measures should be considered:

- Preserve the original citizen report for reference.
- Mark missing information as unknown instead of generating assumptions.
- Flag uncertain classifications for human review.
- Verify possible duplicate reports before merging them.
- Regularly test and evaluate AI models.
- Allow authorized responders to correct AI-generated results.
- Protect citizen information from unauthorized access.
- Avoid depending entirely on AI for critical emergency decisions.

### 11.3 Human Verification

Human verification is the process in which authorized emergency responders review AI-generated information and make necessary corrections.

For example, if AI assigns a Medium priority to a fire emergency but the report mentions people trapped inside a building, a human responder should review the information and reassess the urgency.

Human verification is important because AI predictions may contain errors or misunderstand the actual emergency situation.

AI should support emergency responders rather than replace human judgment.

### 11.4 Handling Uncertain Reports

When a report does not contain enough information, RESQGRID should avoid making unsupported predictions.

The proposed system should:

- Mark unclear emergency categories as Unknown.
- Identify missing or insufficient information.
- Request additional details from citizens where possible.
- Flag uncertain reports for human verification.
- Avoid assigning falsely confident predictions.

### 11.5 Privacy and Data Security

Emergency reports may contain personal and sensitive information. RESQGRID should follow appropriate privacy and security practices.

These include:

- Collecting only necessary citizen information.
- Restricting access to authorized users.
- Securely storing personal and contact information.
- Protecting information during transmission and storage.
- Avoiding exposure of personal information in public incident summaries.
- Following appropriate data retention and deletion policies.

### 11.6 Conclusion

RESQGRID aims to use AI to improve emergency report classification, priority assessment, duplicate detection and incident summarization.

However, AI systems have limitations and cannot guarantee completely accurate results. Therefore, human verification, data privacy and safety measures are essential parts of the proposed system.

The final objective is to develop a reliable AI-assisted emergency management system that supports responders in understanding and managing emergency situations more efficiently.
