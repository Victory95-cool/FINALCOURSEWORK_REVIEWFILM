# Film Review Management System

A role-based PHP/MySQL web application for managing films, film reviews, reviewer accounts, watchlists, and administrator-reviewer conversations.

The project runs on XAMPP and uses server-rendered PHP templates with plain CSS and JavaScript.

## Features

### Reviewer

- Register and sign in with a username or email.
- Reset an account password with a time-limited reset token.
- Search and filter films by title, genre, director, star, year, and rating.
- View film details, cast, director, and paginated reviews.
- Submit, edit, and delete owned reviews.
- Attach an image to a review.
- Maintain a watchlist and profile avatar.
- Send messages to administrators and reply inside conversation threads.
- View an administrator-assigned ban message.

### Administrator

- Sign in through a separate administrator area.
- Create, edit, search, filter, and delete films.
- Manage film genres, directors, cast, posters, and descriptions.
- Create, edit, search, sort, and delete reviews.
- Create, edit, search, ban, unban, and delete reviewer accounts.
- Update administrator profile details and avatar.
- Read and respond to reviewer conversations in the mailbox.

### Security

- PDO with prepared statements.
- Password hashing with `password_hash()` and verification with `password_verify()`.
- CSRF validation for state-changing requests.
- Server-side input, ownership, file type, MIME type, and file size checks.
- Role-based session checks for reviewer and administrator areas.
- One-hour password reset tokens stored as SHA-256 hashes.

## Technology

| Component | Technology |
|---|---|
| Backend | PHP |
| Database | MySQL or MariaDB |
| Database API | PDO |
| Frontend | HTML5, CSS3, JavaScript |
| Development environment | XAMPP |
| Icons | Font Awesome |
| Director/star selection | jQuery + Select2 |

## Project Structure

```text
Films/
├── index.php                       # Public home page
├── films.php                       # Film list and search
├── filmdetail.php                  # Film details, reviews, and watchlist
├── review.php                      # Public review list
├── addreview.php                   # Submit a reviewer review
├── editreview.php                  # Edit an owned reviewer review
├── delete.php                      # Shared public deletion handler
├── contact_admin.php               # Send a message to an administrator
├── conversation.php                # Reviewer conversation thread
├── mailbox_reviewer.php            # Reviewer inbox and unread messages
├── user_profile.php                # Reviewer profile, ratings, and watchlist
├── watchlist.php                   # Add/remove films from a watchlist
│
├── Login/
│   ├── addreviewers.php            # Reviewer registration
│   ├── signin.php                  # Reviewer sign-in
│   ├── password_reset.php          # Time-limited password reset
│   └── logout.php                  # Reviewer sign-out
│
├── Admin/
│   ├── addfilms.php                # Add a film
│   ├── editfilms.php               # Edit a film
│   ├── films.php                   # Film management and filters
│   ├── addreview.php               # Create a review as admin
│   ├── editreview.php              # Edit a review
│   ├── admin_review.php            # Review moderation and search
│   ├── delete.php                  # Admin deletion handler
│   ├── addreviewers.php            # Create a reviewer account
│   ├── editreviewers.php           # Edit reviewer details
│   ├── reviewers.php               # Reviewer management
│   ├── ban_reviewer.php            # Ban or unban a reviewer
│   ├── profile.php                 # Administrator profile
│   ├── mailbox_admin.php           # Administrator inbox
│   ├── contact_rev.php             # Start or respond to a reviewer conversation
│   ├── conversation.php            # Administrator conversation thread
│   └── login/
│       ├── Login.php               # Main administrator sign-in page
│       ├── index.php               # Administrator login entry point
│       ├── Check.php               # Login credential check
│       ├── Validate.php            # Session and authorization validation
│       ├── Notauthorised.php       # Unauthorized-access page
│       ├── Wrongpassword.php       # Invalid-password view
│       └── Logout.php              # Administrator sign-out
│
├── classes/
│   ├── Database.php                # PDO connection and prepared-query helper
│   ├── Admin.php                   # Administrator data operations
│   ├── AdminAuth.php               # Administrator sessions and authorization
│   ├── Reviewer.php                # Reviewer CRUD and password reset operations
│   ├── ReviewerAuth.php            # Reviewer sessions and authorization
│   ├── User.php                    # Shared user identity model
│   ├── UserController.php          # Reviewer sign-up and sign-in workflow
│   ├── Film.php                    # Film CRUD, filters, and pagination
│   ├── Review.php                  # Review CRUD and image metadata
│   ├── Conversation.php            # Conversations and mailbox operations
│   ├── Watchlist.php               # Add/remove/list reviewer watchlists
│   ├── ProfileImage.php            # Profile avatar validation and storage
│   ├── ImageUpload.php             # Poster and review image validation/storage
│   ├── Pagination.php              # Shared pagination calculations
│   └── Csrf.php                    # CSRF token generation and validation
│
├── includes/
│   └── bootstrap.php               # Loads classes and initializes shared instances
│
├── templates/
│   ├── admin_layout.html.php       # Shared administrator page layout
│   ├── admin_login.html.php        # Administrator login form
│   ├── admin_films.html.php        # Administrator film list
│   ├── admin_addfilms.html.php     # Add-film form
│   ├── admin_editfilms.html.php    # Edit-film form
│   ├── admin_review.html.php       # Administrator review list
│   ├── admin_addreview.html.php    # Admin add-review form
│   ├── admin_editreview.html.php   # Admin edit-review form
│   ├── admin_reviewers.html.php    # Reviewer management list
│   ├── admin_addreviewers.html.php # Admin add-reviewer form
│   ├── admin_editreviewers.html.php
│   │                               # Admin edit-reviewer form
│   ├── admin_profile.html.php      # Administrator profile dialog
│   ├── admin_mailbox.html.php      # Administrator mailbox
│   ├── admin_contactrev.html.php   # Admin reviewer-contact form
│   ├── admin_conversation.html.php # Administrator conversation
│   ├── pagination.html.php         # Administrator pagination controls
│   ├── user_layout.html.php        # Shared reviewer/public layout
│   ├── user_home.html.php          # Public home-page content
│   ├── user_films.html.php         # Public film list
│   ├── user_filmdetail.html.php    # Film details and paginated reviews
│   ├── user_review.html.php        # Public review list
│   ├── user_addreview.html.php     # Reviewer review form
│   ├── user_editreview.html.php    # Reviewer edit-review form
│   ├── user_profile.html.php       # Reviewer profile and watchlist
│   ├── user_signin.html.php        # Reviewer sign-in form
│   ├── user_addreviewers.html.php  # Reviewer registration form
│   ├── user_password_reset.html.php
│   │                               # Password reset form
│   ├── user_banned.html.php        # Banned-reviewer message
│   ├── user_contact_admin.html.php # Reviewer admin-contact form
│   ├── user_conversation.html.php  # Reviewer conversation
│   ├── user_reviewer_mailbox.html.php
│   │                               # Reviewer mailbox
│   └── user_pagination.html.php    # Public/reviewer pagination controls
│
├── images/
│   ├── *.jpg/png/webp              # Film posters and static media
│   ├── avatars/                    # Reviewer/admin profile images
│   └── review-images/              # Meme images attached to reviews
│
├── style.css                       # Public/reviewer stylesheet
├── admin_style.css                 # Administrator stylesheet
├── finalcoursework.sql             # Database schema and seed data
└── README.md                       # Project documentation
```

## Architecture Diagram
[![Architecture diagram of victory95-cool/finalcoursework_reviewfilm](https://gitdiagram.com/victory95-cool/finalcoursework_reviewfilm/diagram.png)](https://gitdiagram.com/victory95-cool/finalcoursework_reviewfilm?utm_source=readme&utm_medium=picture)

## Installation

### Requirements

- XAMPP with Apache and MySQL/MariaDB.
- PHP 7.4 or newer.
- A modern web browser.

### Setup

1. Copy the project to the XAMPP document root, for example:

   ```text
   D:\xampp\htdocs\COMP1842\Coursework - Baseline\Films
   ```

2. Start **Apache** and **MySQL** from the XAMPP Control Panel.

3. Open phpMyAdmin:

   ```text
   http://localhost/phpmyadmin
   ```

4. Create a database named `finalcoursework`.

5. Import `finalcoursework.sql` into the new database.

6. Verify the connection settings in `classes/Database.php`:

   ```php
   'mysql:host=localhost; dbname=finalcoursework; charset=utf8mb4'
   ```

   Update the host, database name, username, or password if your XAMPP configuration differs.

7. Open the application through localhost, for example:

   ```text
   http://localhost/COMP1842/Coursework%20-%20Baseline/Films/
   ```

## Main Routes

| Role | URL | Purpose |
|---|---|---|
| Public | `index.php` | Home page |
| Public | `films.php` | Search and browse films |
| Public | `filmdetail.php?id=<film_id>` | Film details and reviews |
| Reviewer | `Login/addreviewers.php` | Registration |
| Reviewer | `Login/signin.php` | Sign in |
| Reviewer | `Login/password_reset.php` | Password reset |
| Reviewer | `user_profile.php` | Profile, avatar, and watchlist |
| Reviewer | `addreview.php` | Submit a review |
| Reviewer | `mailbox_reviewer.php` | Inbox |
| Administrator | `Admin/login/Login.php` | Administrator sign in |
| Administrator | `Admin/films.php` | Film management |
| Administrator | `Admin/admin_review.php` | Review management |
| Administrator | `Admin/reviewers.php` | Reviewer management |
| Administrator | `Admin/mailbox_admin.php` | Administrator mailbox |

## Database

The SQL dump creates and seeds the following core tables:

- `admins`
- `reviewers`
- `film`
- `genre`
- `directors`
- `stars`
- `film_stars`
- `review`
- `watchlist`
- `conversations`
- `mails_box`
- `password_reset`

Existing reviewer accounts may contain a password hash or no password at all. Use the password-reset page to assign a password to an existing account.

## Upload Directories

- Film posters: `images/`
- Profile avatars: `images/avatars/`
- Review images: `images/review-images/`
- Other root media: `images/`

The Apache process must have read access to these folders and write access where uploads are enabled.

## Usage

1. Register a reviewer account or reset an existing account password.
2. Sign in and browse the film catalogue.
3. Open a film, read its reviews, and add it to the watchlist.
4. Submit a rating and optional review image.
5. Update profile details and avatar from the reviewer profile page.
6. Use the mailbox to communicate with administrators.
7. Sign in through the administrator area to manage films, reviews, and accounts.

## Troubleshooting

| Problem | Check |
|---|---|
| Database connection fails | Apache/MySQL status, database name, and PDO credentials |
| SQL import fails | Create an empty `finalcoursework` database and use the utf8mb4 collation |
| Styles or images do not load | Project URL, folder names, relative paths, and Apache permissions |
| Upload fails | Directory existence, PHP upload settings, and Apache write permissions |
| Password reset link fails | Token expiry, token usage, and the correct localhost project URL |
| Reset email is not sent | Configure PHP mail hosting or use the local reset-link view |
| Session ends unexpectedly | PHP session settings and browser cookies |

## Project Information

- **Course:** COMP1842
- **Repository:** [Victory95-cool/FINALCOURSEWORK_COMP1841_REVIEWFILM](https://github.com/Victory95-cool/FINALCOURSEWORK_COMP1841_REVIEWFILM)
- **Purpose:** Coursework and educational demonstration
- **Last updated:** December 3, 2026
