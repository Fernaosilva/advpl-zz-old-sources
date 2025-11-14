#INCLUDE "FIVEWIN.CH"
#INCLUDE "MATA950.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณAjGimDF  บAutor  ณ Bruno Matos        บ Data ณ  23/01/2014  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAjusta e cria as perguntas a serem consideras no registro    ฑฑ
บฑฑ           PRE do GIMDF.INI 											   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGIMDF.INI                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function AjGimDF

Local aHelpPor	:= {}
Local aHelpEng	:= {}                                 				
Local aHelpSpa	:= {}


Aadd( aHelpPor, "Informe se esta GIM ้ Normal ou se ้    " )
Aadd( aHelpPor, "Retificadora.                           " )
PutSx1("GIMDF ","01","Tipo","Tipo:","Tipo","mv_ch1","C",12,0,1,"C","","","","","mv_par01","Normal","Normal","Normal","","Retificadora","Retificadora","Retificadora","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}                                 				
aHelpSpa	:= {}

Aadd( aHelpPor, "Informe qual ้ a situa็ใo da Declara็ใo." )
PutSx1("GIMDF ","02","Situa็ใo:","Situa็ใo:","Situa็ใo:","mv_ch2","C",13,0,0,"C","","","","","mv_par02","Com Movimento","Com Movimento","Com Movimento","","Sem Movimento","Sem Movimento","Sem Movimento","Encerramento","Encerramento","Encerramento","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}                                 				
aHelpSpa	:= {}
Aadd( aHelpPor, "Informe o N๚mero do Cadastro Fiscal do  " )
Aadd( aHelpPor, "Distrito Federal encontrado no Documento" )
Aadd( aHelpPor, "de Identifica็ใo Fiscal - DIF           " )
PutSx1("GIMDF ","03","Cadastro Fiscal:","Cadastro Fiscal:","Cadastro Fiscal:","mv_ch3","N",13,0,0,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)        			

aHelpPor	:= {}
aHelpEng	:= {}                                 				
aHelpSpa	:= {}
Aadd( aHelpPor, "Informe o Endere็o Eletr๔nico para o    " )
Aadd( aHelpPor, "envio e recebimentos de mensagens.      " )
PutSx1("GIMDF ","04","e-mail:","e-mail:","e-mail:","mv_ch4","C",30,0,0,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)        			

aHelpPor	:= {}
aHelpEng	:= {}                                 				
aHelpSpa	:= {}
Aadd( aHelpPor, "Informe o valor das mercadorias         " )
Aadd( aHelpPor, "Tributadas do estoque inventariado no   " )
Aadd( aHelpPor, "๚ltimo dia do ano.                      " )
PutSx1("GIMDF ","05","Estoque Tributado (31/12):","Estoque Tributado (31/12):","Estoque Tributado (31/12):","mv_ch5","N",11,2,0,"G","","","","","mv_par05","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)        			

aHelpPor	:= {}
aHelpEng	:= {}                                 				
aHelpSpa	:= {}
Aadd( aHelpPor, "Informe o valor das mercadorias Nใo     " )
Aadd( aHelpPor, "Tributadas do estoque inventariado no   " )
Aadd( aHelpPor, "๚ltimo dia do ano.                      " )
PutSx1("GIMDF ","06","Estoque Nใo Tributado (31/12):","Estoque Nใo Tributado (31/12):","Estoque Nใo Tributado (31/12):","mv_ch6","N",11,2,0,"G","","","","","mv_par06","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)        			

aHelpPor	:= {}
aHelpEng	:= {}                                 				
aHelpSpa	:= {}
Aadd( aHelpPor, "Informe o valor das mercadorias Isentas/" )
Aadd( aHelpPor, "Outras do estoque inventariado no ๚ltimo" )
Aadd( aHelpPor, "dia do ano.                             " )
PutSx1("GIMDF ","07","Estoque Isentas/Outr (31/12):","Estoque Isentas/Outr (31/12):","Estoque Isentas/Outr (31/12):","mv_ch7","N",11,2,0,"G","","","","","mv_par07","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}                                 				
aHelpSpa	:= {}
Aadd( aHelpPor, "Informe o valor das Despesas realizadas " )
Aadd( aHelpPor, "ou a realizar relativamente ao perํodo  " )
Aadd( aHelpPor, "de refer๊ncia da declara็ใo.            " )
PutSx1("GIMDF ","08","Despesas:","Despesas:","Despesas:","mv_ch8","N",11,2,0,"G","","","","","mv_par08","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)        			

aHelpPor	:= {}
aHelpEng	:= {}                                 				
aHelpSpa	:= {}
Aadd( aHelpPor, "Informe a Data de Encerramento das      " )
Aadd( aHelpPor, "Atividades da Empresa. S๓ informar se a " )
Aadd( aHelpPor, "Situa็ใo da Declara็ใo for de           " )
Aadd( aHelpPor, "Encerramento.                           " )
PutSx1("GIMDF ","09","Data de Encerramento:","Data de Encerramento:","Data de Encerramento:","mv_ch9","D",8,0,0,"G","","","","","mv_par09","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)        			

aHelpPor	:= {}
aHelpEng	:= {}                                 				
aHelpSpa	:= {}
Aadd( aHelpPor, "Informe o Nome do S๓cio, Titular ou     " )
Aadd( aHelpPor, "Representante Legal da Empresa.         " )
PutSx1("GIMDF ","10","Nome do Representante:","Nome do Representante:","Nome do Representante:","mv_cha","C",40,0,0,"G","","","","","mv_par10","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)        			

aHelpPor	:= {}
aHelpEng	:= {}                                 				
aHelpSpa	:= {}
Aadd( aHelpPor, "Informe o CPF do S๓cio, Titular ou      " )
Aadd( aHelpPor, "Representante Legal da Empresa.         " )
PutSx1("GIMDF ","11","CPF do Representante:","CPF do Representante:","CPF do Representante:","mv_chb","N",11,0,0,"G","","","","","mv_par11","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)        			

//Valida se a pergunta estแ diferente, se for verdadeiro exclui.

If SX1->(dbSeek(Padr("GIMDF",Len(SX1->X1_GRUPO))+'12')) .And. SX1->X1_PERGUNT # "Consolida Por CNPJ ?"
	If RecLock('SX1',.F.)
	   DbDelete()
	   MsUnLock()
	EndIf
EndIf


aHelpPor	:= {}
aHelpEng	:= {}                                 				
aHelpSpa	:= {}
Aadd( aHelpPor,	 'Aglutina a impressใo do relatorio por '   )
Aadd( aHelpPor,	 'CNPJ respeitando a sele็ใo de filiais ')
Aadd( aHelpPor,	 'realizada pelo usuario. Este tratamento'  )
Aadd( aHelpPor,	 'somente sera realizado quando utilizada'	)
Aadd( aHelpPor,	 'a pergunta de sele็ใo de filiais.'	    )
Aadd( aHelpPor,	 'Tratamento disponivel somente para '		)
Aadd( aHelpPor,	 'ambientes DBAccess.'	                    )  
Aadd( aHelpEng,	 'Coalesces printing of the report by '     )
Aadd( aHelpEng,	 'CNPJ  respecting the selection of '		)
Aadd( aHelpEng,	 'branches held by the User. This treatment')
Aadd( aHelpEng,	 'will be performed only used when the'		)
Aadd( aHelpEng,	 'question of selecting branches.'	    	)
Aadd( aHelpEng,	 'Treatment available only for DBAccess '	)
Aadd( aHelpEng,	 'environments.'	                  		)   
Aadd( aHelpSpa,	 'Fusiona la impresi๓n del informe de '  	)
Aadd( aHelpSpa,	 'CNPJ sobre la selecci๓n de las '		)
Aadd( aHelpSpa,	 'sucursales que tiene el usuario. Se'  	)
Aadd( aHelpSpa,	 'llevarแ a cabo este tratamiento s๓lo se'	)
Aadd( aHelpSpa,	 'utiliza cuando la cuesti๓n de la'	    	)
Aadd( aHelpSpa,	 'selecci๓n de ramas. El tratamiento disponible ')
Aadd( aHelpSpa,	 's๓lo para entornos DBAccess.'	            )
PutSx1( "GIMDF ","12","Consolida Por CNPJ ?","Consolida por CNPJ ?","Consolida por CNPJ ?","mv_chc","N",1,0,0,"C","","","","","mv_par12","Sim","Si","Yes","","Nao","No","No","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)			

Return      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณSelFil  บAutor  ณ Bruno Matos        บ Data ณ  23/01/2014   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConcatena filiais para serem considerada em um Contem($)    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGIMDF.INI                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function SelFil(cFil)

Local nForFilial 

If Empty( aFilsCalc )
	Return
EndIf

For nForFilial := 1 To Len( aFilsCalc )

	If aFilsCalc[ nForFilial, 1 ]  
	
	   cFil+= aFilsCalc[ nForFilial, 2 ]+"/"
	
	EndIF
Next 

Return(cFil)