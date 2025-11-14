#Include 'Protheus.ch'
#Include "Average.ch"
#Include "TOPCONN.CH"

/*
Funcao                     : UPDEDC007
Parametros                 : Objeto de update PAI
Retorno                    : Nenhum
Objetivos                  : Atualização de dicionários e helps
Revisao                    :
Obs.                       :
*/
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

/*
Funcao                     : UPDEDC016
Parametros                 : Objeto de update PAI
Retorno                    : Nenhum
Objetivos                  : Atualização de dicionários e helps
Revisao                    :
Obs.                       :
*/
Function UPDEDC016(o)

//LRS - 04/12/2017
o:TableStruct("SX3",{"X3_CAMPO"   , "X3_USADO"},2)
o:TableData('SX3'  ,{'ED0_PERCPE' ,TODOS_MODULOS})

Return NIL

/*
Funcao                     : UPDEDC017
Parametros                 : Objeto de update PAI
Retorno                    : Nenhum
Objetivos                  : Atualização de dicionários e helps
Revisao                    :
Obs.                       :
*/
Function UPDEDC017(o)

//NCF - 04/05/2018
o:TableStruct("SX3",{"X3_CAMPO"   , "X3_PICTURE"},2)
o:TableData('SX3'  ,{'ED1_AC'     , Replicate( "9" , TamSX3("ED1_AC")[1] )    })
o:TableData('SX3'  ,{'ED2_AC'     , Replicate( "9" , TamSX3("ED2_AC")[1] )    })
o:TableData('SX3'  ,{'ED3_AC'     , Replicate( "9" , TamSX3("ED3_AC")[1] )    })
o:TableData('SX3'  ,{'ED4_AC'     , Replicate( "9" , TamSX3("ED4_AC")[1] )    })

Return NIL