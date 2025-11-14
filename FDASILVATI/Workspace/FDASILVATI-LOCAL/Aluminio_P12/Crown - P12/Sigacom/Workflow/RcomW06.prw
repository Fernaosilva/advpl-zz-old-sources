#Include "Rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ RcomW06  บAutor  ณ Sergio Oliveira    บ Data ณ  Dez/2006   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Emite as notificacoes e envia por e-mail.                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ          ณ U_RcomW06( <ExpC1>, <ExpC2>, <ExpC3>, <ExpC4>, <ExpC5> )   บฑฑ
ฑฑบ Sintaxe  ณ                                                            บฑฑ
ฑฑบ          ณ 1. Linha do Assunto do E-mail;                             บฑฑ
ฑฑบ          ณ 2. Titulo da Notitifacao;                                  บฑฑ
ฑฑบ          ณ 3. Descricao Detalhada da Notificacao;                     บฑฑ
ฑฑบ          ณ 4. Usuario a Enviar a Notificacao ou e-Mail Direto;        บฑฑ
ฑฑบ          ณ 5. Path + Arquivo a Atachar.                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณPROGRAMADOR    ณDATA    ณ ALTERACAO OCORRIDA 				          ณฑฑ
ฑฑณFernando Avelarณ24/05/11ณ Enviar e-mail com copia oculta               ณฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function RcomW06(pcAssunto, pcTitulo, pcDetalhe, pcUsuario, pcAtachar)
                  
oProcess          	:= TWFProcess():New( "000001", "Notificacao Avulsa" )
oProcess          	:NewTask( "Notificacao Avulsa", "\workflow\html\notificacoes.htm" )
oProcess:cSubject 	:= pcAssunto
If '@' $ pcUsuario
	oProcess:cTo   	:= pcUsuario

	*---------------------------------------------------------------*
	*Alterado por Fernando Avelar em 24/05/11 - Enviar copia oculta *
	*---------------------------------------------------------------*
	oProcess:cBCC := GetMv("CE_WFCBCC")		   
	*---------------------------------------------------------------*

Else
	oProcess:cTo    := UsrRetMail(pcUsuario)

	*---------------------------------------------------------------*
	*Alterado por Fernando Avelar em 24/05/11 - Enviar copia oculta *
	*---------------------------------------------------------------*
	oProcess:cBCC := GetMv("CE_WFCBCC")		   
	*---------------------------------------------------------------*

EndIf
oProcess:UserSiga	:= '000000'  // Fixo Administrador
oProcess:NewVersion(.T.)
oHtml     			:= oProcess:oHTML
oHtml:ValByName( "REFERENTE", pcTitulo)
oHtml:ValByName( "DESCRICAO", pcDetalhe)
If pcAtachar # Nil    
	oProcess:AttachFile(Upper(pcAtachar))
EndIf        

_cID := oProcess:fProcessId

oProcess:Start()

Return(_cID)