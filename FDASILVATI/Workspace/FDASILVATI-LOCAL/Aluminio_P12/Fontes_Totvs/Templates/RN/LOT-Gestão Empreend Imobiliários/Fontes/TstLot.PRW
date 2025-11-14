#include "ap5mail.ch"

Function TstLot

Local lEnviado   := .T.
Local lConectou  := .T.

CONNECT SMTP SERVER "smtp.ciacity.com.br" ACCOUNT "erp@ciacity.com.br" PASSWORD "siga02" Result lConectou
MailAuth("erp@ciacity.com.br" ,"siga02")

SEND MAIL FROM "erp@ciacity.com.br" ;
To "carlosg@microsiga.com.br" ;
SUBJECT	"Teste de envio" ;
Body "Apenas um teste";
RESULT lEnviado
	
DISCONNECT SMTP SERVER


Return