@echo off
echo Creating 10 sample blog posts...

curl -X POST "http://localhost:8081/api/blogs" -H "Content-Type: application/json" -H "Authorization: Basic YWRtaW46YWRtaW5wYXNz" -d "{\"title\":\"Getting Started with React\",\"contentMarkdown\":\"# React Basics\n\nReact is a powerful JavaScript library for building user interfaces. Learn the fundamentals of component-based development.\",\"author\":\"Alice Johnson\"}"

curl -X POST "http://localhost:8081/api/blogs" -H "Content-Type: application/json" -H "Authorization: Basic YWRtaW46YWRtaW5wYXNz" -d "{\"title\":\"JavaScript ES6 Features\",\"contentMarkdown\":\"# Modern JavaScript\n\nES6 introduced arrow functions, destructuring, and many other powerful features for modern web development.\",\"author\":\"Bob Smith\"}"

curl -X POST "http://localhost:8081/api/blogs" -H "Content-Type: application/json" -H "Authorization: Basic YWRtaW46YWRtaW5wYXNz" -d "{\"title\":\"CSS Grid Layout Guide\",\"contentMarkdown\":\"# CSS Grid Layout\n\nCSS Grid is a powerful layout system for creating complex web layouts with ease and flexibility.\",\"author\":\"Carol Davis\"}"

curl -X POST "http://localhost:8081/api/blogs" -H "Content-Type: application/json" -H "Authorization: Basic YWRtaW46YWRtaW5wYXNz" -d "{\"title\":\"Node.js Best Practices\",\"contentMarkdown\":\"# Node.js Development\n\nLearn the best practices for building scalable server-side applications with Node.js and Express.\",\"author\":\"David Wilson\"}"

curl -X POST "http://localhost:8081/api/blogs" -H "Content-Type: application/json" -H "Authorization: Basic YWRtaW46YWRtaW5wYXNz" -d "{\"title\":\"Database Design Principles\",\"contentMarkdown\":\"# Database Design\n\nGood database design is fundamental to building scalable and maintainable applications.\",\"author\":\"Emma Brown\"}"

curl -X POST "http://localhost:8081/api/blogs" -H "Content-Type: application/json" -H "Authorization: Basic YWRtaW46YWRtaW5wYXNz" -d "{\"title\":\"Python for Beginners\",\"contentMarkdown\":\"# Python Programming\n\nPython is a versatile programming language perfect for beginners and experienced developers alike.\",\"author\":\"Frank Miller\"}"

curl -X POST "http://localhost:8081/api/blogs" -H "Content-Type: application/json" -H "Authorization: Basic YWRtaW46YWRtaW5wYXNz" -d "{\"title\":\"Web Security Fundamentals\",\"contentMarkdown\":\"# Web Security\n\nLearn about common security vulnerabilities and how to protect your web applications from attacks.\",\"author\":\"Grace Lee\"}"

curl -X POST "http://localhost:8081/api/blogs" -H "Content-Type: application/json" -H "Authorization: Basic YWRtaW46YWRtaW5wYXNz" -d "{\"title\":\"Docker Container Guide\",\"contentMarkdown\":\"# Docker Containers\n\nDocker simplifies application deployment by packaging applications and their dependencies into containers.\",\"author\":\"Henry Taylor\"}"

curl -X POST "http://localhost:8081/api/blogs" -H "Content-Type: application/json" -H "Authorization: Basic YWRtaW46YWRtaW5wYXNz" -d "{\"title\":\"API Design Best Practices\",\"contentMarkdown\":\"# REST API Design\n\nLearn how to design clean, maintainable, and scalable REST APIs for your applications.\",\"author\":\"Ivy Chen\"}"

curl -X POST "http://localhost:8081/api/blogs" -H "Content-Type: application/json" -H "Authorization: Basic YWRtaW46YWRtaW5wYXNz" -d "{\"title\":\"Machine Learning Basics\",\"contentMarkdown\":\"# Introduction to ML\n\nMachine learning is transforming how we solve complex problems. Start your journey here.\",\"author\":\"Jack Anderson\"}"

echo.
echo All 10 blog posts created successfully!
pause