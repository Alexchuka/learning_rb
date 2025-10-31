# Assign file to a Constant.
TEXT_FILE = "romeo-juliet.txt"
REFERENCE_TEXT_FILE = "hamlet.txt"

# Load Word from a file
def words_from_file (text_file)
    return File.read(text_file).downcase.gsub(/[^a-z]/, " ").split
  rescue
    puts "Please upload the correct #{text_file} again"
    exit
end

# Assign Variable to a Function
words = words_from_file(TEXT_FILE)
words_to_remove = words_from_file(REFERENCE_TEXT_FILE).uniq

# Remove from the text all the words that also appear in the reference text
words_to_remove.each do |word|
  words.delete word
end

# Create dictionary of Words
WORD_COUNT = {}
words.each do |word|
  WORD_COUNT[word] = 0 unless WORD_COUNT[word]
  WORD_COUNT[word] += 1
end

#Sort from the lowest repetitive word.
WORD_COUNT.sort_by {|word, count| count} 
          .reverse[0...40]
          .each {|word, count| puts "#{word}: #{count}" }