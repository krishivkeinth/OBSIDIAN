# OBSIDIAN - Database Access Governance Platform



OBSIDIAN is a Flask-based Database Access Governance prototype designed to help organisations manage, monitor, and audit database access.



## Problem Statement



Database permissions can accumulate over time due to employee role changes, temporary privileges that are not revoked, inactive accounts, and excessive access.



OBSIDIAN aims to provide visibility and governance over database access through a centralised platform.



## Objectives



\- Centralised visibility of database assets and accounts.

\- Role-based access control for platform users.

\- Access request and approval management.

\- Time-limited database access.

\- Risk identification and monitoring.

\- Audit logging of important activities.

\- Access review and accountability.



## Technology Stack



| Component | Technology |

|---|---|

| Backend | Python, Flask |

| Database | MySQL 8 |

| ORM | Flask-SQLAlchemy |

| Database migrations | Flask-Migrate |

| Authentication | Flask-Login |

| Frontend | HTML, CSS, Bootstrap (if used) |

| Environment management | Python virtual environment |



## Project Structure



```text

OBSIDIAN/

â”œâ”€â”€ app/

â”‚   â”œâ”€â”€ auth/

â”‚   â”œâ”€â”€ dashboard/

â”‚   â”œâ”€â”€ models/

â”‚   â”œâ”€â”€ services/

â”‚   â”œâ”€â”€ static/

â”‚   â””â”€â”€ templates/

â”œâ”€â”€ database/

â”‚   â””â”€â”€ SQL schema and setup scripts

â”œâ”€â”€ documentation/

â”œâ”€â”€ tests/

â”œâ”€â”€ config.py

â”œâ”€â”€ requirements.txt

â”œâ”€â”€ run.py

â”œâ”€â”€ project\_structure.txt

â””â”€â”€ README.md

```



## Database Modules



The database schema includes:



\- Departments

\- Users

\- Roles

\- Permissions

\- User-role assignments

\- Role-permission assignments

\- Database assets

\- Database accounts

\- Account permissions

\- Access requests

\- Request approvals

\- Risk findings

\- Audit logs

\- Access reviews

\- Notifications



## Current Implementation Status



OBSIDIAN is a work-in-progress academic prototype.



The current implementation includes the initial Flask application, authentication, dashboard, database schema, and platform role-permission structure.



Additional governance workflows and demonstration features are under development.



## Setup Instructions



### 1. Clone the repository



```bash

git clone https://github.com/krishivkeinth/OBSIDIAN.git

cd OBSIDIAN

```



### 2. Create a virtual environment



```bash

python -m venv obsenv

```



### 3. Activate the environment



Windows PowerShell:



```powershell

.\\obsenv\\Scripts\\Activate.ps1

```



### 4. Install dependencies



```bash

pip install -r requirements.txt

```



### 5. Configure environment variables



Create a local `.env` file containing the required database connection and Flask configuration values.



Do not commit `.env` or database credentials to GitHub.



### 6. Set up MySQL



Execute the SQL scripts in the `database/` directory in their numbered order.



### 7. Run the application



```bash

python run.py

```



## Security Considerations



\- Passwords are stored as password hashes.

\- Environment variables are used for sensitive configuration.

\- Platform access is controlled through roles and permissions.

\- Important activities are recorded in audit logs.



## Academic Project



\*\*Project Name:\*\* OBSIDIAN  

\*\*Project Domain:\*\* Database Management Systems  

\*\*Project Type:\*\* Database Access Governance Prototype



\---



\*OBSIDIAN - Bringing visibility, accountability, and governance to database access.\*


