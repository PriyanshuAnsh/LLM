#ifndef TOKENIZER_H
#define TOKENIZER_H

#include <cstdint>
#include <stddef.h>

#define TOKEN_INVALID UINT32_MAX
#define VOCAB_MAX_BYTE 256

typedef unsigned char byte;
typedef uint32_t TokenId;


typedef struct {
    size_t length;
    byte id_to_byte[VOCAB_MAX_BYTE];
    TokenId byte_to_id[VOCAB_MAX_BYTE];
} Vocabulary;


/**
 * Encode the TokenID by using the lookup table in the Vocabulary struct.
 * @param vocabulary A Pointer to the vocabulary struct that holds the look-up table.
 * @param text The text to encode by using the lookup table in the Vocabulary struct
 * @param length The Length of the text to encode.
 * @param output_arr A Pointer to the output array to put encodings to; must have size for the length.
 */
void encode(const Vocabulary *vocabulary, const byte *text, size_t length, TokenId *output_arr);

/**
 * Decodes the TokenID by using the lookup table in the Vocabulary struct.
 * @param id The Token id of the text to decode by using the lookup table in the Vocabulary struct
 */
void decode(TokenId id);


#endif