# 🎯 InspireCLI - Daily Inspiration Command Line Tool

> *Get instant motivation, laughter, and knowledge right in your terminal!*

A powerful command-line application that delivers motivational quotes, clean jokes, and fascinating facts. Built with Xojo using modern API 2.0 and SQLite database for lightning-fast performance.

## ✨ Features

- 🎲 **Random Inspiration**: 75+ high-quality entries from reputable sources
- 📂 **Smart Filtering**: Focus on quotes, jokes, or facts
- ⭐ **Favorites System**: Save and revisit your favorite content
- 🚀 **Instant Performance**: SQLite database for offline-first experience
- 🌍 **Cross-Platform**: macOS, Windows, and Linux support
- 📚 **Source Attribution**: Content linked to organizations like NASA, BBC, Today.com

## 🚀 Quick Start Tutorial

### Step 1: Run Your First Inspiration
```bash
# Get random inspiration (quotes, jokes, or facts)
./InspireCLI
```
**Output Example:**
```
Here's some random inspiration:
"The only way to do great work is to love what you do." - Steve Jobs
```

### Step 2: Explore Categories
```bash
# Get a motivational quote
./InspireCLI/InspireCLI --category=quote
```
**Output Example:**
```
Here's an inspiring quote:
"If you're going through hell, keep going." - Winston Churchill
```

```bash
# Brighten your day with a joke  
./InspireCLI/InspireCLI --category=joke
```
**Output Example:**
```
Here's a joke to brighten your day:
Why don't scientists trust atoms? Because they make up everything!
```

```bash
# Learn something fascinating
./InspireCLI/InspireCLI --category=fact
```
**Output Example:**
```
Here's an interesting fact:
Your brain uses around 20% of your body's energy despite being only 2% of your body weight. (Neuroscience)
```

### Step 3: Save Your Favorites
```bash
# Save content you love
./InspireCLI/InspireCLI --save
```
**Interactive Example:**
```
Here's an entry you might want to save:
"Resilience means you experience, you feel, you fail, you hurt. You fall. But, you keep going." - Yasmin Mogahed

Would you like to save this to your favorites? (y/N): y
[SAVED] Entry saved to your favorites!
```

```bash
# View your saved favorites anytime
./InspireCLI/InspireCLI --favorites
```
**Output Example:**
```
Your Saved Favorites:
1. "The only way to do great work is to love what you do." - Steve Jobs
2. "Resilience means you experience, you feel, you fail, you hurt. You fall. But, you keep going." - Yasmin Mogahed
```

### Step 3: Create & Manage Your Own Content

```bash
# Add your own inspirational content
./InspireCLI/InspireCLI --add
```
**Interactive Example:**
```
Starting interactive content addition...
Select category:
1. Quote
2. Joke
3. Fact
Enter your choice (1-3): 1
Enter the content text: Success is not final, failure is not fatal.
Enter author (optional): Winston Churchill
Content added successfully!
```

```bash
# Find content to manage by searching
./InspireCLI/InspireCLI --search="Churchill"
```
**Output Example:**
```
Searching for content containing: "Churchill"
Found 2 results:

[ID: 15] If you're going through hell, keep going. - Winston Churchill
[ID: 78] Success is not final, failure is not fatal. - Winston Churchill
```

```bash
# Remove content you no longer want (using ID from search)
./InspireCLI/InspireCLI --delete=78
```
**Output Example:**
```
Deleting content with ID: 78
[SUCCESS] Content deleted successfully.
```

## 📖 Complete Command Reference

| Command | Description | Example |
|---------|-------------|---------|
| `./InspireCLI/InspireCLI` | Random content from all categories | Shows quote, joke, or fact randomly |
| `--category=quote` | Show inspirational quote | Motivational quotes from famous people |
| `--category=joke` | Show clean, family-friendly joke | Puns and wordplay suitable for all ages |
| `--category=fact` | Show fascinating fact/trivia | Science, nature, and history facts |
| `--save` | Save displayed content to favorites | Interactive prompt to save |
| `--favorites` | Display your saved favorites | List all previously saved content |
| `--add` | Add new content interactively | Create your own quotes, jokes, or facts |
| `--search=<text>` | Find content containing specific text | Returns matching entries with IDs |
| `--delete=<id>` | Remove content by ID number | Delete specific content using ID from search |
| `--help` | Show help message | Complete usage information |

## 🎨 What's Inside the Database

### 📝 Inspirational Quotes (25 entries)
- **Steve Jobs**: Innovation and work philosophy
- **Winston Churchill**: Perseverance and leadership  
- **Muhammad Ali**: Training and championship mindset
- **Martin Luther King Jr.**: Justice and equality
- **Nelson Mandela**: Resilience and recovery
- **Walt Disney**: Dreams and action
- And many more from visionaries and leaders

### 😄 Clean Family Jokes (25 entries)  
- **Puns and Wordplay**: "What's the best thing about Switzerland? The flag is a big plus!"
- **Science Humor**: "Why don't scientists trust atoms? They make up everything!"
- **Dad Jokes**: Clean, family-friendly humor suitable for all ages
- **Everyday Situations**: Relatable jokes about life and relationships

### 🧠 Fascinating Facts (25 entries)
- **Space & Astronomy**: Mars sunsets are blue, lightning temperature facts
- **Animal Biology**: Octopus hearts, sloth breathing abilities  
- **Human Body**: Brain energy usage, bone development
- **History**: Shortest wars, first novels, ancient discoveries
- **Nature**: Honey preservation, cloud weight, weather phenomena

## 🛠 Technical Details

- **Built with**: Xojo 2025.021 using API 2.0
- **Database**: SQLite with structured schema
- **Platforms**: macOS, Windows, Linux
- **Performance**: Offline-first with instant responses
- **Content Quality**: All entries rated and sourced from reputable organizations

## 🔧 Installation & Setup

### Prerequisites
- **Xojo 2025.021** (or newer) for compilation
- **Git** for cloning the repository

### Build from Source
1. **Clone the repository**:
   ```bash
   git clone <repository-url>
   cd InspireCLI
   ```

2. **Open in Xojo**:
   - Launch Xojo IDE
   - Open `InspireCLI.xojo_project`

3. **Build the application**:
   - Select your target platform (macOS, Windows, or Linux)
   - Click **Build** or **Run** to compile
   - The executable will be created in the `InspireCLI` folder

4. **Test the build**:
   ```bash
   ./InspireCLI/InspireCLI --help
   ```

### Important Notes
- **Database Location**: The SQLite database (`content.db`) is automatically located in:
  1. **Primary**: Parent directory of the executable (development setup)
  2. **Fallback**: Same directory as the executable (deployment setup)
- **Content Database**: The repository includes a pre-populated database with 75+ inspirational quotes, jokes, and facts
- **Cross-Platform**: The same source code builds for macOS, Windows, and Linux platforms
- **Flexible Deployment**: Works both during development and after copying executable elsewhere

### Deployment Options

#### Option 1: Use in Development Directory
```bash
# Works immediately after building
./InspireCLI/InspireCLI --help
```

#### Option 2: Portable Deployment
```bash
# Create a deployment folder
mkdir ~/InspireCLI-portable
cp InspireCLI/InspireCLI ~/InspireCLI-portable/
cp content.db ~/InspireCLI-portable/

# Use from deployment folder  
cd ~/InspireCLI-portable
./InspireCLI --help
```

#### Option 3: Add to PATH (Global Access)
**macOS/Linux:**
```bash
# Copy both executable and database
sudo cp InspireCLI/InspireCLI /usr/local/bin/
sudo cp content.db /usr/local/bin/

# Now use from anywhere
InspireCLI --category=quote
```

**Windows:**
1. Create a folder like `C:\Tools`
2. Copy `InspireCLI\InspireCLI.exe` and `content.db` there
3. Add `C:\Tools` to your system PATH
4. Use `InspireCLI` from any Command Prompt

## 🎯 Daily Usage Tips

### Morning Motivation
```bash
# Start your day with inspiration
InspireCLI --category=quote
```

### Lunch Break Laughs  
```bash
# Get a quick laugh during breaks
InspireCLI --category=joke
```

### Learning Moments
```bash  
# Discover fascinating facts anytime
InspireCLI --category=fact
```

### Building Your Collection
```bash
# Save content that resonates with you
InspireCLI --save

# Review your collection
InspireCLI --favorites
```

### Creating Your Own Content
```bash
# Add your own inspirational content
InspireCLI --add

# Search and manage content
InspireCLI --search="motivation"

# Remove unwanted content by ID
InspireCLI --delete=123
```

## 🌟 Why InspireCLI?

- **⚡ Fast**: SQLite database ensures instant responses
- **📖 Quality Content**: Curated from reputable sources like NASA, BBC Science Focus
- **🎯 Focused**: No ads, no distractions, just pure inspiration
- **💾 Personal**: Build your own collection of favorites
- **🛠️ Customizable**: Add, search, and manage your own inspirational content
- **🔍 Searchable**: Find exactly what you need with full-text search
- **🔒 Private**: All data stays on your device
- **🌍 Universal**: Works everywhere, no internet required

---

*Built with ❤️ using Xojo. Get inspired, stay motivated, learn something new! 🚀*