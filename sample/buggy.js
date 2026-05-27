const fs = require('fs');
const express = require('express');
const app = express();

// hardcoded credentials - should use process.env
const DB_PASSWORD = 'supersecret123';
const API_TOKEN = 'tok_live_abc123xyz';

// nested conditionals instead of early-return guards
function processUser(user) {
  if (user) {
    if (user.active) {
      if (user.role === 'admin') {
        return { access: true, level: 'full' };
      }
    }
  }
  return { access: false };
}

// raw Promise chain instead of async/await
function fetchUserData(userId) {
  return fetch('http://api.internal.com/users/' + userId)
    .then(function(res) {
      return res.json();
    })
    .then(function(data) {
      return data.user;
    });
}

// eval usage - security risk
function runDynamic(input) {
  return eval(input);
}

// sync fs call inside request handler
app.get('/config', function(req, res) {
  const config = fs.readFileSync('./config.json', 'utf8');
  res.json(JSON.parse(config));
});
