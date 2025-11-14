/*
Funcao      : UI086459
Objetivos   : Corrigir a consulta padrão dos campos relacionadas a NCM.
Autor       : Diogo Felipe dos Santos 
Data/Hora   : 07/06/2011 - 17:00
*/

*------------------------*
User Function UI086459(o)
*------------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI086459(o)}} }
   oUpd:cTitulo    := "Consulta Padrão dos campos de NCM"
   oUpd:cDescricao := "Este Update implementa a correção nas consulta padrão dos campos EX-NCM (YD_EX_NCM) e EX-NBM (YD-EX_NBM), para que ao alterar o campo POS. IPI/NCM (YD_TEC) os campos relacionados sejam preenchidos com as informações corretas."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Trade-Easy.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI086459(o)
*-------------------------*
o:TableStruct("SXB",{"XB_ALIAS" ,"XB_TIPO" ,"XB_SEQ" ,"XB_COLUNA"  ,"XB_DESCRI"   ,"XB_DESCSPA"   ,"XB_DESCENG"    ,"XB_CONTEM"})                
        //           "XB_ALIAS" ,"XB_TIPO" ,"XB_SEQ" ,"XB_COLUNA"  ,"XB_DESCRI"   ,"XB_DESCSPA"   ,"X5_DESCENG"   ,"XB_CONTEM"
   Aadd(o:aSXB,{"SYD"      ,"1"       ,"01"     ,"DB"         ,"TEC"         ,"TEC"          ,"TEC"          ,"SYD"            })
   Aadd(o:aSXB,{"SYD"      ,"2"       ,"01"     ,"01"         ,"Codigo"      ,"Codigo"       ,"Code"         ,""               })	
   Aadd(o:aSXB,{"SYD"      ,"2"       ,"02"     ,"02"         ,"Descricao"   ,"Descripcion"  ,"Description"  ,""               })
   Aadd(o:aSXB,{"SYD"      ,"4"       ,"01"     ,"01"         ,"Codigo"      ,"Codigo"       ,"Code"         ,"YD_TEC"         })	   
   Aadd(o:aSXB,{"SYD"      ,"4"       ,"01"     ,"02"         ,"Descricao"   ,"Descripcion"  ,"Description"  ,"YD_DESC_P"      })   
   Aadd(o:aSXB,{"SYD"      ,"4"       ,"01"     ,"03"         ,"EX-NCM"      ,"EX-NCM"       ,"EX-NCM"       ,"YD_EX_NCM"      })
   Aadd(o:aSXB,{"SYD"      ,"4"       ,"01"     ,"04"         ,"EX-NBM"      ,"EX-NBM"       ,"EX-NBM"       ,"YD_EX_NBM"      })
   Aadd(o:aSXB,{"SYD"      ,"4"       ,"02"     ,"01"         ,"Descricao"   ,"Descripcion"  ,"Description"  ,"YD_DESC_P"      })
   Aadd(o:aSXB,{"SYD"      ,"4"       ,"02"     ,"02"         ,"Codigo"      ,"Codigo"       ,"Code"         ,"YD_TEC"         })
   Aadd(o:aSXB,{"SYD"      ,"4"       ,"02"     ,"03"         ,"EX-NCM"      ,"EX-NCM"       ,"EX-NCM"       ,"YD_EX_NCM"      })
   Aadd(o:aSXB,{"SYD"      ,"4"       ,"02"     ,"04"         ,"EX-NBM"      ,"EX-NBM"       ,"EX-NBM"       ,"YD_EX_NBM"      })
   Aadd(o:aSXB,{"SYD"      ,"5"       ,"01"     ,""	          ,""		     ,""             ,""             ,"SYD->YD_TEC"    })
   Aadd(o:aSXB,{"SYD"      ,"5"       ,"02"     ,""	          ,""		     ,""             ,""             ,"SYD->YD_EX_NCM" })
   Aadd(o:aSXB,{"SYD"      ,"5"       ,"03"     ,""	          ,""		     ,""             ,""             ,"SYD->YD_EX_NBM" })
   
   Aadd(o:aSXB,{"WD2"      ,"1"       ,"01"     ,"DB"         ,"EX-NCM"      ,"EX-NCM"       ,"EX-NCM"       ,"SYD"            })    
   Aadd(o:aSXB,{"WD2"      ,"2"       ,"01"     ,"02"         ,"Descricao"   ,"Descripcion"  ,"Description"  ,""               })   
   Aadd(o:aSXB,{"WD2"      ,"2"       ,"02"     ,"01"         ,"Codigo"      ,"Codigo"       ,"Code"         ,""               })    
   Aadd(o:aSXB,{"WD2"      ,"4"       ,"01"     ,"01"         ,"Descricao"   ,"Descripcion"  ,"Description"  ,"YD_DESC_P"      })    
   Aadd(o:aSXB,{"WD2"      ,"4"       ,"01"     ,"02"         ,"Codigo"      ,"Codigo"       ,"Code"         ,"YD_TEC"         })    
   Aadd(o:aSXB,{"WD2"      ,"4"       ,"01"     ,"03"         ,"EX-NCM"      ,"EX-NCM"       ,"EX-NCM"       ,"YD_EX_NCM"      })    
   Aadd(o:aSXB,{"WD2"      ,"4"       ,"01"     ,"04"         ,"EX-NBM"      ,"EX-NBM"       ,"EX-NBM"       ,"YD_EX_NBM"      })    
   Aadd(o:aSXB,{"WD2"      ,"4"       ,"02"     ,"01"         ,"Codigo"      ,"Codigo"       ,"Code"         ,"YD_TEC"         })    
   Aadd(o:aSXB,{"WD2"      ,"4"       ,"02"     ,"02"         ,"Descricao"   ,"Descripcion"  ,"Description"  ,"YD_DESC_P"      })    
   Aadd(o:aSXB,{"WD2"      ,"4"       ,"02"     ,"03"         ,"EX-NCM"      ,"EX-NCM"       ,"EX-NCM"       ,"YD_EX_NCM"      })    
   Aadd(o:aSXB,{"WD2"      ,"4"       ,"02"     ,"04"         ,"EX-NBM"      ,"EX-NBM"       ,"EX-NBM"       ,"YD_EX_NBM"      })    
   Aadd(o:aSXB,{"WD2"      ,"5"       ,"01"     ,""           ,""            ,""             ,""             ,"SYD->YD_EX_NCM" })    
   Aadd(o:aSXB,{"WD2"      ,"5"       ,"02"     ,""           ,""            ,""             ,""             ,"SYD->YD_EX_NBM" }) 
   Aadd(o:aSXB,{"WD2"      ,"6"       ,"01"		,""           ,""      		 ,""	         ,""             ,"FiltroNCM()"    }) 
   
   Aadd(o:aSXB,{"WD3"      ,"1"       ,"01"     ,"DB"         ,"EX-NBM"      ,"EX-NBM"       ,"EX-NBM"       ,"SYD"            })        
   Aadd(o:aSXB,{"WD3"      ,"2"       ,"01"     ,"02"         ,"Descricao"   ,"Descricao"    ,"Description"  ,""               })        
   Aadd(o:aSXB,{"WD3"      ,"2"       ,"02"     ,"01"         ,"Codigo"      ,"Codigo"       ,"Code"         ,""               })        
   Aadd(o:aSXB,{"WD3"      ,"4"       ,"01"     ,"01"         ,"Descricao"   ,"Descricao"    ,"Description"  ,"YD_DESC_P"      })        
   Aadd(o:aSXB,{"WD3"      ,"4"       ,"01"     ,"02"         ,"Codigo"      ,"Codigo"       ,"Code"         ,"YD_TEC"         })        
   Aadd(o:aSXB,{"WD3"      ,"4"       ,"01"     ,"03"         ,"EX-NCM"      ,"EX-NCM"       ,"EX-NCM"       ,"YD_EX_NCM"      })        
   Aadd(o:aSXB,{"WD3"      ,"4"       ,"01"     ,"04"         ,"EX-NBM"      ,"EX-NBM"       ,"EX-NBM"       ,"YD_EX_NBM"      })        
   Aadd(o:aSXB,{"WD3"      ,"4"       ,"02"     ,"01"         ,"Codigo"      ,"Codigo"       ,"Code"         ,"YD_TEC"         })        
   Aadd(o:aSXB,{"WD3"      ,"4"       ,"02"     ,"02"         ,"Descricao"   ,"Descricao"    ,"Description"  ,"YD_DESC_P"      })        
   Aadd(o:aSXB,{"WD3"      ,"4"       ,"02"     ,"03"         ,"EX-NCM"      ,"EX-NCM"       ,"EX-NCM"       ,"YD_EX_NCM"      })        
   Aadd(o:aSXB,{"WD3"      ,"4"       ,"02"     ,"04"         ,"EX-NBM"      ,"EX-NBM"       ,"EX-NBM"       ,"YD_EX_NBM"      })        
   Aadd(o:aSXB,{"WD3"      ,"5"       ,"01"     ,""           ,""            ,""             ,""             ,"SYD->YD_EX_NBM" })
   Aadd(o:aSXB,{"WD3"      ,"6"       ,"01"     ,""           ,"Filtro NCM"  ,"Filtro NCM"   ,"Filter NCM"   ,"FiltroNCM()"    })   

   aAdd(o:aDel,{"SXB",{"SYD","5"      ,"01"     ,"01"         ,""            ,""             ,""             ,""               }})   
   
Return NIL