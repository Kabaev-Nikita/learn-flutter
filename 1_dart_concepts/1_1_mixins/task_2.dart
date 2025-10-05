void main() {
  // Implement an extension on [String], parsing links from a text.
  //
  // Extension should return a [List] of texts and links, e.g.:
  // - `Hello, google.com, yay` ->
  //   [Text('Hello, '), Link('google.com'), Text(', yay')].
  String text = 'Hello, google.com, yay and visit example.org for more info';
  List<dynamic> result = text.parseLinks();
  print(result);
}

class Text {
  final String content;
  const Text(this.content);
  
  @override
  String toString() => 'Text(\'$content\')';
}

class Link {
  final String url;
  const Link(this.url);
  
  @override
  String toString() => 'Link(\'$url\')';
}

extension LinkParsing on String {
  List<dynamic> parseLinks() {
    List<dynamic> result = [];
    List<String> words = this.split(' ');
    String currentText = '';
    
    for (int i = 0; i < words.length; i++) {
      String word = words[i];
      
      // Check if the word is a link (simple heuristic)
      if (_isLikelyUrl(word)) {
        // If there's accumulated text, add it first
        if (currentText.isNotEmpty) {
          result.add(Text(currentText));
          currentText = '';
        }
        // Add the link
        result.add(Link(word));
      } else {
        // Add to regular text
        currentText += (currentText.isEmpty ? '' : ' ') + word;
      }
    }
    
    // Add any remaining text
    if (currentText.isNotEmpty) {
      result.add(Text(currentText));
    }
    
    return result;
  }
  
  bool _isLikelyUrl(String word) {
    // Simple check: contains a dot and doesn't end with a dot
    if (word.contains('.') && !word.endsWith('.') && word.length > 3) {
      // Check that it contains only valid URL characters
      return RegExp(r'^[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(word);
    }
    return false;
  }
}