#!/bin/bash
# Download images from Google Photos URLs

urls=(
"https://lh3.googleusercontent.com/p/AF1QipN0dy4_6IMfhORKiXmgu_E_8V5VWIq2D9EFpaIk=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/p/AF1QipMua7_BesbleJ9tDbP8EH4KBnUoVEi_vARqB8mX=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/p/AF1QipNE-lwYdlFiIXaz6HNYZIRnaoJa_BFdNwXE0h2w=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/p/AF1QipNe_FAUw94LqLE5eWs3NtXT8PiL_8RshQgAsFlc=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/p/AF1QipNNsVqQJ_zYLq_riXlKjDiPAB6GJpIrQ8MUkPAN=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/p/AF1QipN6kZPfeeEZcKRyFGkcFnDbxIk7m36B5cXsXB5s=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/p/AF1QipP5KCo4CFNFwiEcDwcxKo53IkJsFv9jyhs40hoj=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/gps-cs-s/AG0ilSzhFfGiOJ3M1mLaDYbVNjFu7bUqBXIxOsrVlYEPUIocf9xQPbj_4yHIDr6x103STg8HOnfWOZFApZhpRZSkP3WmwIYdBeIvTl1wo1gjQIFBzwBOq78aduo_toM2ZK-Zy5gL5xHY=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/p/AF1QipNAwfBqGVs6ozQhV-fNdFh2GpKDBfd2dkCi0t71=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/gps-cs-s/AG0ilSxKO_fsnTmyksPZnu614IgJUxCdk6gQgqAVkoYcbEguZuhgKD7v5xsBQHBB0essecwg8seD9G0wkxLHBOnrRm5h6HWrihRum2KmfbpCJ8rSTVpb90i6Vc6PdHp9ZZtHPjfqqWHGvyH07853=w1920-h1080-k-no"
)

counter=1
for url in "${urls[@]}"; do
  echo "Downloading image $counter..."
  curl -s -L "$url" -o "images/downloaded/cafe-$counter.jpg"
  ((counter++))
done

echo "Downloaded ${#urls[@]} images successfully!"
