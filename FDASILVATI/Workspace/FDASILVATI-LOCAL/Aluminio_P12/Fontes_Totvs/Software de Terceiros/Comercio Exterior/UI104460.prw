/*
Funcao      : UI104460
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Laércio G. Souza Junior
Data/Hora   : 07/11/2013
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UI104460(o)
*----------------------*
If FindFunction("AVUpdate01")
	oUpd           	 := AVUpdate01():New()
	oUpd:aChamados   := { {EIC,{|o|UI104460(o)}} }
	oUpd:cTitulo     := "Ajuste SX3 Para Campos do Desembaraço"
	oUpd:cDescricao  := "Este Update implementa atualização dos campos W6_VIA_TRA, W6_ORIGEM, W6_DEST, W6_TIPOCON e W6_PAISPRO no dicionario SX3"
	oUpd:Init(o)
Else
	MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UI104460(o)
*-------------------------*


	o:TableStruct("SX3",{"X3_CAMPO"  , "X3_WHEN"},2)
	o:TableData  ("SX3",{"W6_VIA_TRA", "DI400ENC(1)" })
	o:TableData  ("SX3",{"W6_ORIGEM" , "DI400ENC(1)" })
	o:TableData  ("SX3",{"W6_DEST"   , "DI400ENC(1)" })
	o:TableData  ("SX3",{"W6_TIPOCON", "DI400ENC(1)" })
	o:TableData  ("SX3",{"W6_PAISPRO", "DI400ENC(1)" })

Return Nil
