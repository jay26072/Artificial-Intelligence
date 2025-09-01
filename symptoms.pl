%4 Implement a simple expert system to identify diseases based on symptoms.

%Facts

% Symptoms for diseases

symptom(fever).
symptom(cough).
symptom(sorethrot).
symptom(headache).
symptom(runinose).
symptom(bodyache).
symptom(fatigut).
symptom(chills).
symptom(nausea).
symptom(rash).
symptom(lost_of_taste).

%Rules

%Diseases Rules based on symptoms.

diseases(cold):-symptom(cough),symptom(runinose),symptom(sorethrot).

diseases(flu):-symptom(fever),symptom(cough),symptom(fatigut),symptom(chills).

diseases(covid19):-symptom(fever),symptom(cough),symptom(nausea),symptom(lost_of_taste),symptom(headache),symptom(bodyache).