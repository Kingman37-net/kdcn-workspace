# Tor Anonymity Toolkit

## Commands
- Start Tor: `tor &`
- Check anonymous IP: `torsocks curl ip-api.com`
- Browse anonymously: `torsocks lynx <url>`
- Use proxychains: `proxychains4 curl <url>`

## Test Your Setup
`torsocks curl https://check.torproject.org/`

## Security Notes
- Tor hides your IP and location
- Use HTTPS whenever possible
- Do not log in to personal accounts over Tor
