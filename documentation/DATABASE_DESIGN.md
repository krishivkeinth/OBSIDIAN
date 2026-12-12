# OBSIDIAN - Database Design Documentation



## 1. Database Overview



OBSIDIAN uses a relational database named `obsidian_db`, implemented using MySQL 8.



The database is designed to support database access governance by maintaining information about users, departments, roles, permissions, database assets, database accounts, access requests, approvals, risk findings, audit logs, and access reviews.



## 2. Database Tables



The database contains the following tables:



| No. | Table | Purpose |

|---|---|---|

| 1 | departments | Stores organisational departments. |

| 2 | users | Stores application user information. |

| 3 | roles | Defines application roles. |

| 4 | permissions | Defines application permissions. |

| 5 | user_roles | Maps users to roles. |

| 6 | role_permissions | Maps roles to permissions. |

| 7 | database_assets | Stores registered database assets. |

| 8 | database_accounts | Stores accounts associated with database assets. |

| 9 | account_permissions | Stores permissions assigned to database accounts. |

| 10 | access_requests | Stores database access requests. |

| 11 | request_approvals | Stores approval decisions. |

| 12 | risk_findings | Stores identified access risks. |

| 13 | audit_logs | Records important application activities. |

| 14 | access_reviews | Stores periodic access review information. |

| 15 | notifications | Stores system notifications. |



## 3. Primary Keys and Foreign Keys



Primary keys uniquely identify records within each table.



Foreign keys establish relationships between tables and maintain referential integrity.



Examples of relationships include:



\- `users.department_id` references `departments.department_id`.

\- `user_roles.user_id` references `users.user_id`.

\- `user_roles.role_id` references `roles.role_id`.

\- `role_permissions.role_id` references `roles.role_id`.

\- `role_permissions.permission_id` references `permissions.permission_id`.

\- `database_accounts.asset_id` references `database_assets.asset_id`.

\- `account_permissions.account_id` references `database_accounts.account_id`.

\- `access_requests.user_id` references `users.user_id`.

\- `request_approvals.request_id` references `access_requests.request_id`.



## 4. Relationship Design



### One-to-Many Relationships



\- One department can contain multiple users.

\- One database asset can contain multiple database accounts.

\- One database account can have multiple permission records.

\- One user can create multiple access requests.

\- One user can generate multiple audit log entries.



### Many-to-Many Relationships



The application implements many-to-many relationships through junction tables.



\*\*Users and Roles\*\*



The `user_roles` table connects users and roles.



\*\*Roles and Permissions\*\*



The `role_permissions` table connects roles and permissions.



These relationships allow users to receive multiple roles and roles to contain multiple permissions.



## 5. Role-Based Access Control



OBSIDIAN implements Role-Based Access Control (RBAC).



The initial application roles are:



1\. SUPER_ADMIN

2\. SECURITY_ADMIN

3\. DATABASE_ADMIN

4\. APPROVER

5\. DEVELOPER

6\. AUDITOR



Permissions are assigned to roles, and roles are assigned to users.



This separates user identity from the permissions granted to that user.



## 6. Access Governance Workflow



The intended access governance workflow consists of:



1\. A user requests access to a database asset.

2\. The request is recorded in `access_requests`.

3\. An authorised approver reviews the request.

4\. The approval decision is recorded in `request_approvals`.

5\. Approved access can be assigned to a database account.

6\. Important activities are recorded in `audit_logs`.



## 7. Risk Management



The `risk_findings` table supports tracking potential database access risks.



The schema includes risk categories such as:



\- EXCESSIVE_PRIVILEGE

\- DORMANT_ACCOUNT

\- EXPIRED_ACCESS

\- PRIVILEGE_CONFLICT

\- ROLE_ACCUMULATION

\- UNREVIEWED_ACCESS



Risk severity levels include LOW, MEDIUM, HIGH, and CRITICAL.



## 8. Audit Logging



The `audit_logs` table maintains records of important activities.



It stores:



\- User responsible for the activity.

\- Activity type.

\- Activity description.

\- Entity affected.

\- Activity status.

\- Timestamp.

\- IP address, when available.



This supports accountability and audit investigations.



## 9. Access Reviews



The `access_reviews` table supports periodic reviews of database access.



Review statuses include:



\- PENDING

\- APPROVED

\- REVOKE_REQUIRED



This helps identify access that may no longer be required.



## 10. Design Limitations and Future Improvements



The current schema represents the initial database design.



Potential improvements include:



\- Object-level database permissions.

\- Explicit mapping between human users and database accounts.

\- Database-level role inheritance.

\- Automated expiration and revocation of temporary permissions.

\- More detailed access review workflows.

\- Automated risk detection.



These improvements would strengthen the platform's ability to represent effective database access across an organisation.



\---



\*\*Project:\*\* OBSIDIAN  

\*\*Database:\*\* obsidian_db  

\*\*DBMS:\*\* MySQL 8  

\*\*Application Backend:\*\* Python Flask


