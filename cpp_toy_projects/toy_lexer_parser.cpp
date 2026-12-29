#include <iostream>
#include <map>
#include <string>
#include <unordered_map>
#include <filesystem>
#include <concepts>
#include <vector>

using namespace std;

enum class TokenType { ADD, INTO, GET, FROM, REMOVE, NONE };

std::unordered_map<std::string, TokenType> token_type_catalog = {
    {"ADD", TokenType::ADD},
    {"INTO", TokenType::INTO},
    {"GET", TokenType::GET},
    {"FROM", TokenType::FROM},
    {"REMOVE", TokenType::REMOVE},
    {"NONE", TokenType::NONE}
};

bool Parser(std::string token) {
    try {
        TokenType parsed_token = token_type_catalog.at(token);
        return true;
    } 
    catch(const std::out_of_range &e) {
        return false;
    }
};

class Lexer {
    public:
        TokenType tokenize(std::string query) {

            int char_idx = 0;
            int word_start = 0;
          
            std::string extracted_token = "";
            TokenType tokenized_token;

            for (char character : text) {
                
                if (char_idx == text.length()) {
                    break;
                }

                if (query[char_idx] == ' ') {
                  
                    extracted_token = text.substr(word_start, char_idx - word_start);
                    if (extracted_token == "") {
                        word_start = char_idx + 1;
                        char_idx += 1;
                        continue;
                    }
                  
                    bool parsed_token = Parser(extracted_token);
                    if (parsed_token == true) {
                        word_start = char_idx + 1;
                    }
                } 
                else if (char_idx + 1 == text.length() || extracted_token != "" && char_idx + 1 == query.length()) {
                    extracted_token = text.substr(word_start, char_idx - word_start + 1); 
                    TokenType tokenized_token = token_type_catalog.at(extracted_token);
                }
                char_idx += 1;
            }
        };
};
