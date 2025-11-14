/*
Funcao      : UETRZHBB
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários - SX3
Autor       : Lucas Raminelli 
Data/Hora   : 02/02/2016
*/

*----------------------*
User Function UETRZHBB(o) 
*----------------------*    

	If FindFunction("AVUpdate01")
	   oUpd           	:= AVUpdate01():New()
	   oUpd:aChamados 	:= { {EIC,{|o|UETRZHBB(o)}} }
	   oUpd:cTitulo     := "Criação do Campo EE8_ATOCON"
	   oUpd:cDescricao  := "Criação do Campo EE8_ATOCON para permitir o envio do ato concessório na nota fiscal de saida enviada ao Sefaz"
	   oUpd:Init(o)
	Else
	   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
	EndIf

Return .T.

*-------------------------*
Static Function UETRZHBB(o)
*-------------------------*

	o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"    ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG"   ,"X3_DESCRIC"      ,"X3_DESCSPA"      ,"X3_DESCENG"     ,"X3_PICTURE"   ,"X3_VALID" ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"   ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"                  ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD"})
	o:TableData("SX3"  ,{"EE8"	     , "A4"     , "EE8_ATOCON" ,"C"      ,"13"        , 0          ,"Ato Conces","Acto Conc.","Conces. Act" ,"Ato concessorio" ,"Acto Concesorio" ,"Concession Act" ,"9999999999999",""         ,TODOS_MODULOS , ""         ,""     ,1         ,TAM+ORDEM+USO ,""        ,""          ,""         ,"S" 	     ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,'AP100W("EE8_ATOCON")' ,""         , ""        ,"1"        ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        })       	
   
   Aadd(o:aHelpProb,{"EE8_ATOCON" ,{"Número do Ato Concessorio."}})

Return Nil