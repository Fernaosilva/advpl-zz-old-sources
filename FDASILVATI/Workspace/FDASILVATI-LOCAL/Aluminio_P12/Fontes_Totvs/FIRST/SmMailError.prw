#Include 'Protheus.ch'

Function SmMailError()
Local aRet := MemoRead("\system\errorsender.json")

If !Empty(aRet)
	aRet := SmGetJsonObj(aRet)
Else
	aRet := {"smtp.gmail.com:587", "fly01mailing@gmail.com", "Totvs@123", "SMTP", .T., .T.}
EndIf

aRet := { aRet ;
	,	{	"wilson.tedokon@totvs.com.br" ;
			,"thiago.santos@totvs.com.br" ;
			,"mateus.barbosa@totvs.com.br";
			,"paulo.barbosa@totvs.com.br";
			,"gabriel.hernandes@totvs.com.br";
			,"roberto.soares@totvs.com.br";
		}	;
}

Return aRet