.PHONY: encode decode

encode:
	openssl enc -aes-256-cbc -salt -pbkdf2 \
	  -in plain.md \
	  -out enc.md \
	  -pass file:secret.txt

decode:
	openssl enc -aes-256-cbc -d -salt -pbkdf2 \
	  -in enc.md \
	  -out dec.md \
	  -pass file:secret.txt
