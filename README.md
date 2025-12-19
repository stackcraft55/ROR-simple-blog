# Simple Blog

A simple blog application built with Ruby on Rails.

## Features

- View all published posts on the index page
- View individual posts
- Create new posts
- Edit existing posts
- Delete posts
- **Scheduled Publishing**: Set a future publish date/time for posts. Posts will not appear on the blog until the scheduled time.

## Requirements

- Ruby 3.2.3
- Rails 7.0+
- SQLite3

## Setup

1. Install dependencies:
   ```bash
   bundle install
   ```

2. Set up the database:
   ```bash
   rails db:migrate
   ```

3. Start the server:
   ```bash
   rails server
   ```

4. Open your browser and navigate to `http://localhost:3000`

## Usage

- Click "New Post" to create a new blog post
- Set a "Publish Date & Time" to schedule a post for future publication (leave blank to publish immediately)
- Click on a post title to view the full post
- Click "Edit" to modify an existing post
- Click "Delete" to remove a post

**Scheduled Publishing**: When creating or editing a post, you can set a future date and time in the "Publish Date & Time" field. Posts with a future publish date will not appear on the index page or be accessible until that time arrives.

