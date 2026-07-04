const fs = require('fs');
const path = require('path');

const indexContent = fs.readFileSync('index.html', 'utf8');

const extractRegex = /(    <!-- Header -->[\s\S]*?    <!-- Mobile Offcanvas Menu -->[\s\S]*?    <\/div>\s*<\/div>)/;
const indexMatch = indexContent.match(extractRegex);

if (!indexMatch) {
    console.error("Could not extract master header from index.html");
    process.exit(1);
}

const masterHeader = indexMatch[1];

const publicPages = [
    { file: 'home-2.html', link: 'home-2.html' },
    { file: 'about.html', link: 'about.html' },
    { file: 'services.html', link: 'services.html' },
    { file: 'service-details.html', link: 'services.html' },
    { file: 'pricing.html', link: 'pricing.html' },
    { file: 'gallery.html', link: 'gallery.html' },
    { file: 'booking.html', link: 'none' },
    { file: 'contact.html', link: 'contact.html' },
    { file: 'blog.html', link: 'none' },
    { file: 'blog-details.html', link: 'none' },
    { file: '404.html', link: 'none' },
    { file: 'coming-soon.html', link: 'none' }
];

for (const pageObj of publicPages) {
    const filePath = path.join(__dirname, pageObj.file);
    if (fs.existsSync(filePath)) {
        let content = fs.readFileSync(filePath, 'utf8');
        
        // Find target block
        const targetRegex = /(    <!-- Header -->[\s\S]*?    <!-- Mobile Offcanvas Menu -->[\s\S]*?    <\/div>\s*<\/div>)/;
        
        if (targetRegex.test(content)) {
            let newHeader = masterHeader;
            
            // Remove active class from index.html
            newHeader = newHeader.replace(/class="nav-link active"/g, 'class="nav-link"');
            
            // Add active class to correct link
            if (pageObj.link !== 'none') {
                const linkRegex = new RegExp(`href="${pageObj.link}" class="nav-link"`, 'g');
                newHeader = newHeader.replace(linkRegex, `href="${pageObj.link}" class="nav-link active"`);
            }
            
            content = content.replace(targetRegex, newHeader);
            fs.writeFileSync(filePath, content, 'utf8');
            console.log(`Successfully updated ${pageObj.file}`);
        } else {
            console.log(`WARNING: Could not find header pattern in ${pageObj.file}`);
        }
    }
}
console.log("All done!");
