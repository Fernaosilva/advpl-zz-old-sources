#Include 'Protheus.ch'
#Include "Average.ch"
#Include "TOPCONN.CH"

/*
Funcao                     : UPDEDC005
Parametros                 : Objeto de update PAI
Retorno                    : Nenhum
Objetivos                  : Atualização de dicionários e helps
Autor       			   : Lucas Raminelli - LRS
Data/Hora   			   : 29/07/2015 - 09:00
Data/Hora Ultima alteração : LRS - 29/07/2015 - 09:15
Revisao                    :
Obs.                       :
*/
Function UPDEDC005(o)
Local aOrd := SaveOrd("SX3")

SX3->(DbSetOrder(2))
If SX3->(DbSeek("ED2_IMPORT"))
	Reclock("SX3",.F.)
	SX3->X3_CBOX    := "S=Item Importado;N=Item Nacional"
	SX3->X3_CBOXSPA := "S=Item Importado;N=Item Nacional"
	SX3->X3_CBOXENG := "S=Imported Item;N=National Item"
	SX3->X3_WHEN    := "nOpc == 3"
	SX3->X3_RELACAO := "S"
	SX3->(MSUnlock())
EndIf

RestOrd(aOrd,.T.)
Return NIL


Function UPDEDC007(o)

//LGS-09/12/2015
o:TableStruct('SX3' ,{'X3_CAMPO' ,'X3_F3' },2)
o:TableData  ('SX3' ,{'ED9_AC'   ,'ED3'   })

o:TableStruct("SX3",{"X3_CAMPO"   , "X3_USADO"},2)
o:TableData("SX3"  ,{'A5_VLCOTUS' , EIC_USADO+EDC_USADO})
o:TableData("SX3"  ,{'B1_VLREFUS' , EIC_USADO+EDC_USADO})

o:TableStruct("SX3",{"X3_CAMPO"   , "X3_ORDEM"},2)
o:TableData("SX3"  ,{'ED0_ELETRO' , "06"      })
o:TableData("SX3"  ,{'ED0_DEFERI' , "13"      })

o:TableStruct("SX3",{"X3_CAMPO"   , "X3_RELACAO"                                 },2)
o:TableData("SX3"  ,{'ED0_ENQCOD' , 'If(left(cModal,1) == "1","81101","80000")'  })

o:TableStruct("SX3",{"X3_CAMPO"   , "X3_CBOX"     , "X3_CBOXSPA"  , "X3_CBOXENG"   },2)
o:TableData("SX3"  ,{'ED0_INTEGR' , 'S=Sim;N=Não' , 'S=Sim;N=Não' , 'S=Sim;N=Não'  })

o:TableStruct("SX3",{"X3_CAMPO"   , "X3_RESERV" },2)
o:TableData("SX3"  ,{'ED2_FILORI' , TAM+DEC     })

o:TableStruct("SX3",{"X3_CAMPO"   , "X3_FOLDER" },2)
o:TableData("SX3"  ,{'ED9_PEDIDO' , "1"     })
o:TableData("SX3"  ,{'ED9_CODEXP' , "1"     })
o:TableData("SX3"  ,{'ED9_EXPLOJ' , "1"     })
o:TableData("SX3"  ,{'ED9_QTD'    , "1"     })
o:TableData("SX3"  ,{'ED9_DESEXP' , "1"     })
o:TableData("SX3"  ,{'ED9_MOD_NF' , "2"     })

Return NIL