<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport"
content="width=device-width, initial-scale=1.0">

<title>My Profile | Join The Club Golf</title>

<script src="https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2"></script>

<style>
* {
  box-sizing: border-box;
}

body {
  margin: 0;
  font-family: Arial, sans-serif;
  background: #f3f5ef;
  color: #183d2a;
}

header {
  background: #0f5b2e;
  color: #ffd700;
  padding: 30px 15px;
  text-align: center;
}

header h1 {
  margin: 0 0 10px;
}

main {
  max-width: 900px;
  margin: 30px auto;
  padding: 15px;
}

.card {
  background: white;
  padding: 25px;
  border-radius: 15px;
  margin-bottom: 25px;
  box-shadow: 0 5px 20px #0002;
}

h2 {
  color: #0f5b2e;
}

label {
  display: block;
  margin-top: 15px;
  font-weight: bold;
}

input {
  width: 100%;
  padding: 12px;
  margin-top: 6px;
  border: 1px solid #aaa;
  border-radius: 8px;
  font-size: 16px;
}

button, .button {
  display: inline-block;
  background: #ffd700;
  color: #111;
  border: none;
  border-radius: 8px;
  padding: 12px 20px;
  margin-top: 15px;
  font-weight: bold;
  text-decoration: none;
  cursor: pointer;
}

button:hover, .button:hover {
  background: #ffe55c;
}

.ball {
  padding: 15px;
  border-bottom: 1px solid #ddd;
}

#message {
  margin-top: 15px;
  font-weight: bold;
}

footer {
  text-align: center;
  padding: 25px;
}

@media (max-width: 600px) {
  .card {
    padding: 18px;
  }
}
</style>
</head>

<body>

<header>
  <h1>⛳ JOIN THE CLUB GOLF</h1>
  <p>MY MEMBER PROFILE</p>
</header>

<main>

<section class="card">
  <h2>👤 My Profile</h2>

  <label for="username">Golfer Username</label>
  <input id="username" maxlength="50">

  <label for="fullName">Full Name</label>
  <input id="fullName" maxlength="100">

  <label for="email">Account Email</label>
  <input id="email" readonly>

  <button id="saveProfile" type="button">
    Save Profile
  </button>

  <p id="message" role="status"></p>
</section>

<section class="card">
  <h2>⛳ My Registered Golf Balls</h2>
  <div id="myBalls">Loading golf balls...</div>
</section>

<section class="card">
  <h2>🏆 My Achievements</h2>
  <p>
    Your golf ball journey achievements
    will appear here as we connect the
    trophy system.
  </p>
</section>

<a href="dashboard.html" class="button">
  ← Back to Member Dashboard
</a>

</main>

<footer>
  Every Golf Ball Has a Story
</footer>

<script>

const SUPABASE_URL =
  'https://xdzwilovrapjftnzldfl.supabase.co';

// Replace this placeholder locally with the
// existing publishable/anon key from dashboard.html.
const SUPABASE_KEY = 'sb_publishable_2VUXvTSzPpKLrIHTzUJdEA_IecCiBok';

const supabaseClient =
  window.supabase.createClient(
    SUPABASE_URL,
    SUPABASE_KEY
  );

let currentUser = null;

const message =
  document.getElementById('message');

async function loadProfile() {

  const { data, error } =
    await supabaseClient.auth.getUser();

  if (error || !data.user) {
    window.location.replace('members.html');
    return;
  }

  currentUser = data.user;

