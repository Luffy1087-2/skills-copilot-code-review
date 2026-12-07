# Mergington High School Activities API

A super simple FastAPI application that allows students to view and sign up for extracurricular activities.

## Features

- View all available extracurricular activities
- Sign up for activities

## Getting Started

1. Install the dependencies:

   ```
   pip install -r requirements.txt
   ```

2. Make sure MongoDB is running locally on port `27017`.

3. Run the application from the repository root:

   ```
   uvicorn src.app:app --reload
   ```

4. Open your browser and go to:
   - API documentation: http://localhost:8000/docs
   - Alternative documentation: http://localhost:8000/redoc
   - Application: http://localhost:8000/

## API Endpoints

| Method | Endpoint                                                          | Description                                                         |
| ------ | ----------------------------------------------------------------- | ------------------------------------------------------------------- |
| GET    | `/activities`                                                     | Get all activities, with optional day and time filters              |
| GET    | `/activities/days`                                                | Get the available activity days                                     |
| POST   | `/activities/{activity_name}/signup`                              | Sign up a student (requires teacher authentication)                 |
| POST   | `/activities/{activity_name}/unregister`                          | Unregister a student (requires teacher authentication)              |
| POST   | `/auth/login`                                                     | Authenticate a teacher                                              |
| GET    | `/auth/check-session`                                             | Validate a stored teacher username                                  |

## Data Model

The application uses a simple data model with meaningful identifiers:

1. **Activities** - Uses activity name as identifier:

   - Description
   - Schedule
   - Maximum number of participants allowed
   - List of student emails who are signed up

2. **Students** - Uses email as identifier:
   - Name
   - Grade level

Activities and teacher accounts are stored in MongoDB. The database is initialized with
sample data when the collections are empty.
