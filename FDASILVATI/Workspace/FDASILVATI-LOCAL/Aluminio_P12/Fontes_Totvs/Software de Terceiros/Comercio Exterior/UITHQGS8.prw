/*
Funcao      : UITHQGS8  
Objetivos   : Adicionar campo W6_CO_CARG para a validação de NFE sem numero de D.I 
Autor       : Lucas Raminelli	
Data/Hora   : 4/9/2013 - 9:00  
*/
*----------------------*
User Function UITHQGS8(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UITHQGS8(o)}} }
   oUpd:cTitulo    := "Criação de campo no desembaraço."
   oUpd:cDescricao := "Desenvolvido update para criação dos campos Conhecimento de carga, para verificar se o desembaraço precisa de numero de D.I."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.                                                                                                                          	

*-------------------------*
Static Function UITHQGS8(o)
*-------------------------*
                            
//LRS - Cria campo W6_CO_CARG
	o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"      ,"X3_TITSPA"   ,"X3_TITENG"        ,"X3_DESCRIC"              ,"X3_DESCSPA"              ,"X3_DESCENG"            ,"X3_PICTURE","X3_VALID"		,"X3_USADO"  ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV" ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"		,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
	o:TableData("SX3"  ,{"SW6"       ,"67"      ,"W6_CO_CARG","C"      ,1           ,0           ,"Conh. Carga"    ,"Conh. Carga" ,"Conh. Carga"      ,"Conhecimento de Carga"   ,"Conhecimento de Carga"   ,"Conhecimento de Carga" ,"@!"  	  ,"Pertence('12')" ,"EIC_USADO" ,"'2'"         ,""     ,"0"         , ""         ,""        ,""          ,"U"         ,"N"       ,"A"        ,"R"       ,"S"         ,""  		 ,"1=Sim;2=Nao" ,"1=Si;2=No" ,"1=Yes;2=No",""          ,""       ,""         ,""         ,"3"        ,""       ,""          ,           , "N"       ,            , "N"       ,         })

//LRS - Cria Help F1 do campo

	o:TableData('HELP',{'W6_CO_CARG','Marca se o desembaraço vai possuir D.I.',''})

   
//LRS - Edita o X3_When do W6_DI_NUM

	o:TableStruct	("SX3",	{"X3_CAMPO"   ,	"X3_WHEN"			    })
	o:TableData		("SX3",	{"W6_DI_NUM"  ,	"M->W6_CO_CARG == '2'"  })