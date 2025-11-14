#INCLUDE "UPDNGCH.CH"
#Include "Protheus.ch"

#define UPDVERSAO 01
#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_RESERV_USADO "şÀ"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDMNT37  ³ Autor ³ Rafael Reinert        ³ Data ³03/04/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Update que cria campo TR6_POSCO2, que sera utilizado para   ³±±
±±³          ³gravar a informacao de 2o contador na importacao do CTF.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMNT37()

Local cModulo := "MNT" 
Local bPrepar := {|| UPDMNT37INI() }
Local nVersao := UPDVERSAO
Local bFinish := {|| }
Local bVerEmp := {|| NGUPDGFR()}
NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp)

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDMNT37INI³Autor ³ Rafael Reinert        ³ Data ³03/04/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMNT37                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UPDMNT37INI()
Local cPxTR6, cPxTQQ

aSX2 := {}
aSIX := {}
aSX3 := {}
aSx3Alter := {}

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SX2 º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
aAdd(aSX2,{'TR6',Nil,Nil,Nil,Nil,Nil,Nil})
aAdd(aSX2,{'TPP',Nil,Nil,Nil,Nil,Nil,Nil})
aAdd(aSX2,{'TQQ',Nil,Nil,Nil,Nil,Nil,Nil})

aAdd(aSix,{"TPP","9","TPP_CODBEM+DTOS(TPP_DTLEIT)+TPP_HORA",;
			"Bem+Data Leitura+Hora lancam.",;
			"Bien+Fch.Lectura+Hora asiento",;
			"Asset+Reading Date+Entry Time","S","S"," "})

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SX3 º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
cPxTR6 :=  NGSX3PROXORD('TR6')
aAdd(aSX3,{	'TR6',cPxTR6,'TR6_POSCO2','N',9,0,;		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"2. Contador","Seg.Contador","2nd.Counter",;//Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Posicao Segundo Contador","Situacion Segun. Contador","Second Counter Status",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@E 999,999,999',;					//Picture
				'',;								//Valid
				X3_USADO_EMUSO,;					//Usado
				'',;								//Relacao
				' ',1,X3_RESERV_USADO,'','',;		//F3,Nivel,Reserv,Check,Trigger
				' ','N','A','R',' ',;				//Propri,Browse,Visual,Context,Obrigat
				'',;								//VldUser
				'','','',;							//Box Port.,Box Esp.,Box Ing.
				'','','',' ','',;					//PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '})				//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

cPxTQQ :=  NGSX3PROXORD('TQQ')
aAdd(aSX3,{	'TQQ',cPxTQQ,'TQQ_POSCO2','N',9,0,;		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"2. Contador","Seg.Contador","2nd.Counter",;//Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Posicao Segundo Contador","Situacion Segun. Contador","Second Counter Status",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@E 999,999,999',;					//Picture
				'MNTA700HIS()',;					//Valid
				X3_USADO_EMUSO,;					//Usado
				'',;								//Relacao
				' ',1,X3_RESERV_USADO,'','',;		//F3,Nivel,Reserv,Check,Trigger
				' ','N','A','R',' ',;				//Propri,Browse,Visual,Context,Obrigat
				'',;								//VldUser
				'','','',;							//Box Port.,Box Esp.,Box Ing.
				'','','',' ','',;					//PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '})				//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,	{"TQN","20","TQN_POSCO2","N",09,0,;		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Contador 2","Contador 2","Contador 2",;//Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Posicao Segundo Contador","Situacion Segun. Contador","Second Counter Status",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@E 999,999,999",;				 	//Picture
				"MNA655HO(2)" ,;					//Valid
				X3_USADO_EMUSO,;                  	//Usado
				" " ,;                  			//Relacao
				" ",1,X3_RESERV_USADO," "," ",;     //F3,Nivel,Reserv,Check,Trigger
				" ","N"," "," "," ",;				//Propri,Browse,Visual,Context,Obrigat
				" ",;								//VldUser
				" "," "," ",;						//Box Port.,Box Esp.,Box Ing.
				" ","TIPOACOM2"," "," "," "	})	  	//PictVar,When,Ini BRW,GRP SXG,Folder


aAdd(aHelp,{'TR6_POSCO2',"Posição do contador 2 no momento do abastecimento.",Nil,Nil})
aAdd(aHelp,{'TQQ_POSCO2',"Posição do contador 2 no momento do abastecimento.",Nil,Nil})
aAdd(aHelp,{'TQN_POSCO2',"Posição do contador 2 no momento do abastecimento.",Nil,Nil})

Return