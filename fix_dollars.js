const fs = require('fs');
const path = require('path');

const files = [
  '../lib/services/api_service.dart',
  '../lib/services/auth_service.dart',
  '../lib/screens/users_list_screen.dart'
];

files.forEach(f => {
  const filePath = path.join(__dirname, f);
  if (fs.existsSync(filePath)) {
    let content = fs.readFileSync(filePath, 'utf8');
    content = content.replace(/\\\$/g, '$');
    fs.writeFileSync(filePath, content);
    console.log(`Fixed ${f}`);
  }
});
