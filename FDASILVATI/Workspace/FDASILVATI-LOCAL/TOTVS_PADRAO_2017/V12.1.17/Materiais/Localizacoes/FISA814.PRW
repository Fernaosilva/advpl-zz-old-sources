#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FIVEWIN.CH' 
#INCLUDE 'FISA814.CH'

#DEFINE _SEPARADOR "|"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FISA814    ºAutor³ Luis Samaniego     º Data ³  10/05/2017 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Enviar informacoes de catalogos                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programador ³ Data   ³ BOPS/FNC  ³  Motivo da Alteracao                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³           ³                                     ³±±
±±³            ³        ³           ³                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FISA814()
Private cPath := Alltrim(SuperGetMV("MV_PATH814",,"C:\Temp\FISA814\"))

If ( cPaisLoc == "MEX" )
	f814CatMex()
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Gp310TABPTGºAutor³ Kelly Soares       º Data ³  30/06/2008 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria e preenche tabelas auxiliares padroes.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PORTUGAL                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Rogerio     ³14/08/08³151449³Alteracao da GP310PTG p/preencher tabelas ³±±
±±³Melonio     ³        ³151451³padroes de Portugal-Relatorios Anuais.    ³±±
±±³            ³        ³151453³Quadro de Pessoal/Balanco Anual/Mod.10 IRS³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function f814CatMex()
Local nI		   :=	0
Local cAuxArch   := ""
Local aTamCpo    := {}

Private aTabela  := {}
Private cFilF3I  := xFilial("F3I")
Private cFilF3H  := xFilial("F3H")
Private cNomeArq :=	""


	DbSelectArea("F3H")
	F3H->(DbSetOrder(1))             
	DbSelectArea("F3I")
	F3I->(DbSetOrder(1))                      
	
	/***	c_Aduana	***/
	cNomeArq := 'S001'         
	If !(F3H->(dbSeek(cFilF3H + cNomeArq)))
		aTabela := {}
		aTamCpo := {}
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo de aduanas','01','Aduana' , 'Aduana'     ,'C', 2,0,'@!','NAOVAZIO()','','1'} )
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo de aduanas','02','Descrip', 'Descripción','C',60,0,'@!','NAOVAZIO()','','1'} )
		For nI := 1 To Len(aTabela) 	
			RecLock('F3H',.T.)
			Replace F3H_FILIAL With aTabela[nI][01]
			Replace F3H_CODIGO With aTabela[nI][02]
			Replace F3H_DESC   With aTabela[nI][03]
			Replace F3H_ORDEM  With aTabela[nI][04]	
			Replace F3H_CAMPOS With aTabela[nI][05]	
			Replace F3H_DESCPO With aTabela[nI][06]		
			Replace F3H_TIPO   With aTabela[nI][07]	
			Replace F3H_TAMAN  With aTabela[nI][08]	
			Replace F3H_DECIMA With aTabela[nI][09]		
			Replace F3H_PICTUR With aTabela[nI][10]		
			Replace F3H_VALID  With aTabela[nI][11]		
			Replace F3H_VERSAO With aTabela[nI][12]
			Replace F3H_PESQ   With aTabela[nI][13]		
			MsUnLock()
		Next nI                                      	
	Endif
	
	If !(F3I->(dbSeek(cFilF3I + cNomeArq)))
		aTamCpo := {2,60} //Tamaño de campos definidos en F3H
		cAuxArch := "c_Aduana.csv"
		If File(cPath+cAuxArch)
			Processa( {|| f814ReadFile(cPath+cAuxArch, aTamCpo)}, STR0001, , .T. )
		Else
			MsgAlert(STR0014 + " " + cPath+cAuxArch)	
		EndIf                                        	
	Endif
	
	/***	c_ClaveProdServ	***/          
	cNomeArq := 'S002'         
	If !(F3H->(dbSeek(cFilF3H + cNomeArq)))
		aTabela := {}
		aTamCpo := {}
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo productos/servicios','01','Clave'  , 'ClaveProdServ','C', 8 ,0,'@!','NAOVAZIO()','','1'} )
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo productos/servicios','02','Descrip', 'Descripción'  ,'C',150,0,'@!','NAOVAZIO()','','1'} )
		For nI := 1 To Len(aTabela) 	
			RecLock('F3H',.T.)
			Replace F3H_FILIAL With aTabela[nI][01]
			Replace F3H_CODIGO With aTabela[nI][02]
			Replace F3H_DESC   With aTabela[nI][03]
			Replace F3H_ORDEM  With aTabela[nI][04]	
			Replace F3H_CAMPOS With aTabela[nI][05]	
			Replace F3H_DESCPO With aTabela[nI][06]		
			Replace F3H_TIPO   With aTabela[nI][07]	
			Replace F3H_TAMAN  With aTabela[nI][08]	
			Replace F3H_DECIMA With aTabela[nI][09]		
			Replace F3H_PICTUR With aTabela[nI][10]		
			Replace F3H_VALID  With aTabela[nI][11]		
			Replace F3H_VERSAO With aTabela[nI][12]		
			Replace F3H_PESQ   With aTabela[nI][13]
			MsUnLock()
		Next nI
	Endif
	                     
	If !(F3I->(dbSeek(cFilF3I + cNomeArq)))
		aTamCpo := {8,150} //Tamaño de campos definidos en F3H
		cAuxArch := "c_ClaveProdServ.csv"
		If File(cPath+cAuxArch)
			Processa( {|| f814ReadFile(cPath+cAuxArch, aTamCpo)}, STR0002, , .T. )  
		Else
			MsgAlert(STR0014 + " " + cPath+cAuxArch)	
		EndIf                                  	
	Endif
	
	/***	c_ClaveUnidad	***/            
	cNomeArq := 'S003'         
	If !(F3H->(dbSeek(cFilF3H + cNomeArq)))
		aTabela := {}
		aTamCpo := {}
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo unidades de medida','01','Clave'  , 'ClaveUnidad','C', 3 ,0,'@!','NAOVAZIO()','','1'} )
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo unidades de medida','02','Descrip', 'Descripción','C',100,0,'@!','NAOVAZIO()','','1'} )
		For nI := 1 To Len(aTabela) 	
			RecLock('F3H',.T.)
			Replace F3H_FILIAL With aTabela[nI][01]
			Replace F3H_CODIGO With aTabela[nI][02]
			Replace F3H_DESC   With aTabela[nI][03]
			Replace F3H_ORDEM  With aTabela[nI][04]	
			Replace F3H_CAMPOS With aTabela[nI][05]	
			Replace F3H_DESCPO With aTabela[nI][06]		
			Replace F3H_TIPO   With aTabela[nI][07]	
			Replace F3H_TAMAN  With aTabela[nI][08]	
			Replace F3H_DECIMA With aTabela[nI][09]		
			Replace F3H_PICTUR With aTabela[nI][10]		
			Replace F3H_VALID  With aTabela[nI][11]		
			Replace F3H_VERSAO With aTabela[nI][12]		
			Replace F3H_PESQ   With aTabela[nI][13]
			MsUnLock()
		Next nI
	Endif
	                     
	If !(F3I->(dbSeek(cFilF3I + cNomeArq)))
		aTamCpo := {3,100} //Tamaño de campos definidos en F3H
		cAuxArch := "c_ClaveUnidad.csv"
		If File(cPath+cAuxArch)
			Processa( {|| f814ReadFile(cPath+cAuxArch, aTamCpo)}, STR0003, , .T. )
		Else
			MsgAlert(STR0014 + " " + cPath+cAuxArch)
		EndIf                                    	
	Endif
	
	/***	c_CodigoPostal	***/           
	cNomeArq := 'S004'         
	If !(F3H->(dbSeek(cFilF3H + cNomeArq)))
		aTabela := {}
		aTamCpo := {}
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo de códigos postales','01','Codigo', 'CodigoPostal','C', 5,0,'@!','NAOVAZIO()','','1'} )
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo de códigos postales','02','Estado', 'Estado'      ,'C', 3,0,'@!','NAOVAZIO()','',''} )
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo de códigos postales','03','Munic' , 'Municipio'   ,'C', 3,0,'@!','NAOVAZIO()','',''} )
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo de códigos postales','04','Local' , 'Localidad'   ,'C', 2,0,'@!','NAOVAZIO()','',''} )
		For nI := 1 To Len(aTabela) 	
			RecLock('F3H',.T.)
			Replace F3H_FILIAL With aTabela[nI][01]
			Replace F3H_CODIGO With aTabela[nI][02]
			Replace F3H_DESC   With aTabela[nI][03]
			Replace F3H_ORDEM  With aTabela[nI][04]	
			Replace F3H_CAMPOS With aTabela[nI][05]	
			Replace F3H_DESCPO With aTabela[nI][06]		
			Replace F3H_TIPO   With aTabela[nI][07]	
			Replace F3H_TAMAN  With aTabela[nI][08]	
			Replace F3H_DECIMA With aTabela[nI][09]		
			Replace F3H_PICTUR With aTabela[nI][10]		
			Replace F3H_VALID  With aTabela[nI][11]		
			Replace F3H_VERSAO With aTabela[nI][12]		
			Replace F3H_PESQ   With aTabela[nI][13]
			MsUnLock()
		Next nI
	Endif
	                     
	If !(F3I->(dbSeek(cFilF3I + cNomeArq)))
		aTamCpo := {5,3,3,2} //Tamaño de campos definidos en F3H
		cAuxArch := "c_CodigoPostal.csv"
		If File(cPath+cAuxArch)
			Processa( {|| f814ReadFile(cPath+cAuxArch, aTamCpo)}, STR0004, , .T. ) 
		Else
			MsgAlert(STR0014 + " " + cPath+cAuxArch)
		EndIf                                   	
	Endif
	
	/***	c_FormaPago	***/          
	cNomeArq := 'S005'         
	If !(F3H->(dbSeek(cFilF3H + cNomeArq)))
		aTabela := {}
		aTamCpo := {}
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo de formas de pago','01','FormaPago', 'FormaPago'   ,'C', 2, 0,'@!','NAOVAZIO()','','1'} )
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo de formas de pago','02','Descrip'  , 'Descripción' ,'C', 40,0,'@!','NAOVAZIO()','','1'} )
		For nI := 1 To Len(aTabela) 	
			RecLock('F3H',.T.)
			Replace F3H_FILIAL With aTabela[nI][01]
			Replace F3H_CODIGO With aTabela[nI][02]
			Replace F3H_DESC   With aTabela[nI][03]
			Replace F3H_ORDEM  With aTabela[nI][04]	
			Replace F3H_CAMPOS With aTabela[nI][05]	
			Replace F3H_DESCPO With aTabela[nI][06]		
			Replace F3H_TIPO   With aTabela[nI][07]	
			Replace F3H_TAMAN  With aTabela[nI][08]	
			Replace F3H_DECIMA With aTabela[nI][09]		
			Replace F3H_PICTUR With aTabela[nI][10]		
			Replace F3H_VALID  With aTabela[nI][11]		
			Replace F3H_VERSAO With aTabela[nI][12]		
			Replace F3H_PESQ   With aTabela[nI][13]
			MsUnLock()
		Next nI
	Endif
	                    
	If !(F3I->(dbSeek(cFilF3I + cNomeArq)))
		aTamCpo := {2,40} //Tamaño de campos definidos en F3H
		cAuxArch := "c_FormaPago.csv"
		If File(cPath+cAuxArch)
			Processa( {|| f814ReadFile(cPath+cAuxArch, aTamCpo)}, STR0005, , .T. ) 
		Else
			MsgAlert(STR0014 + " " + cPath+cAuxArch)
		EndIf                                   	
	Endif
	
	/***	c_Impuesto	***/           
	cNomeArq := 'S006'         
	If !(F3H->(dbSeek(cFilF3H + cNomeArq)))
		aTabela := {}
		aTamCpo := {}
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo de impuestos','01','Impuesto', 'Impuesto'   ,'C', 3, 0,'@!','NAOVAZIO()','','1'} )
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo de impuestos','02','Descrip'  , 'Descripción' ,'C', 5,0,'@!','NAOVAZIO()','','1'} )
		For nI := 1 To Len(aTabela) 	
			RecLock('F3H',.T.)
			Replace F3H_FILIAL With aTabela[nI][01]
			Replace F3H_CODIGO With aTabela[nI][02]
			Replace F3H_DESC   With aTabela[nI][03]
			Replace F3H_ORDEM  With aTabela[nI][04]	
			Replace F3H_CAMPOS With aTabela[nI][05]	
			Replace F3H_DESCPO With aTabela[nI][06]		
			Replace F3H_TIPO   With aTabela[nI][07]	
			Replace F3H_TAMAN  With aTabela[nI][08]	
			Replace F3H_DECIMA With aTabela[nI][09]		
			Replace F3H_PICTUR With aTabela[nI][10]		
			Replace F3H_VALID  With aTabela[nI][11]		
			Replace F3H_VERSAO With aTabela[nI][12]		
			Replace F3H_PESQ   With aTabela[nI][13]
			MsUnLock()
		Next nI
	Endif
	                     
	If !(F3I->(dbSeek(cFilF3I + cNomeArq)))
		aTamCpo := {3,5} //Tamaño de campos definidos en F3H
		cAuxArch := "c_Impuesto.csv"
		If File(cPath+cAuxArch)
			Processa( {|| f814ReadFile(cPath+cAuxArch, aTamCpo)}, STR0006, , .T. )            
		Else
			MsgAlert(STR0014 + " " + cPath+cAuxArch)
		EndIf                        	
	Endif
	
	/***	c_MetodoPago	***/        
	cNomeArq := 'S007'         
	If !(F3H->(dbSeek(cFilF3H + cNomeArq)))
		aTabela := {}
		aTamCpo := {}
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo de Método de Pago','01','MetodoPago', 'MetodoPago'   ,'C', 3, 0,'@!','NAOVAZIO()','','1'} )
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo de Método de Pago','02','Descrip'  , 'Descripción'   ,'C', 35,0,'@!','NAOVAZIO()','','1'} )
		For nI := 1 To Len(aTabela) 	
			RecLock('F3H',.T.)
			Replace F3H_FILIAL With aTabela[nI][01]
			Replace F3H_CODIGO With aTabela[nI][02]
			Replace F3H_DESC   With aTabela[nI][03]
			Replace F3H_ORDEM  With aTabela[nI][04]	
			Replace F3H_CAMPOS With aTabela[nI][05]	
			Replace F3H_DESCPO With aTabela[nI][06]		
			Replace F3H_TIPO   With aTabela[nI][07]	
			Replace F3H_TAMAN  With aTabela[nI][08]	
			Replace F3H_DECIMA With aTabela[nI][09]		
			Replace F3H_PICTUR With aTabela[nI][10]		
			Replace F3H_VALID  With aTabela[nI][11]		
			Replace F3H_VERSAO With aTabela[nI][12]		
			Replace F3H_PESQ   With aTabela[nI][13]
			MsUnLock()
		Next nI
	Endif
	                    
	If !(F3I->(dbSeek(cFilF3I + cNomeArq)))
		aTamCpo := {3,35} //Tamaño de campos definidos en F3H
		cAuxArch := "c_MetodoPago.csv"
		If File(cPath+cAuxArch)
			Processa( {|| f814ReadFile(cPath+cAuxArch, aTamCpo)}, STR0007, , .T. )       
		Else
			MsgAlert(STR0014 + " " + cPath+cAuxArch)
		EndIf                          	
	Endif
	
	/***	c_Moneda	***/          
	cNomeArq := 'S008'         
	If !(F3H->(dbSeek(cFilF3H + cNomeArq)))
		aTabela := {}
		aTamCpo := {}
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo de moneda','01','Moneda'  , 'Moneda'       ,'C', 3, 0,'@!','NAOVAZIO()','','1'} )
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo de moneda','02','Descrip' , 'Descripción'  ,'C', 80,0,'@!','NAOVAZIO()','','1'} )
		For nI := 1 To Len(aTabela) 	
			RecLock('F3H',.T.)
			Replace F3H_FILIAL With aTabela[nI][01]
			Replace F3H_CODIGO With aTabela[nI][02]
			Replace F3H_DESC   With aTabela[nI][03]
			Replace F3H_ORDEM  With aTabela[nI][04]	
			Replace F3H_CAMPOS With aTabela[nI][05]	
			Replace F3H_DESCPO With aTabela[nI][06]		
			Replace F3H_TIPO   With aTabela[nI][07]	
			Replace F3H_TAMAN  With aTabela[nI][08]	
			Replace F3H_DECIMA With aTabela[nI][09]		
			Replace F3H_PICTUR With aTabela[nI][10]		
			Replace F3H_VALID  With aTabela[nI][11]		
			Replace F3H_VERSAO With aTabela[nI][12]		
			Replace F3H_PESQ   With aTabela[nI][13]
			MsUnLock()
		Next nI
	Endif
                     
	If !(F3I->(dbSeek(cFilF3I + cNomeArq)))
		aTamCpo := {3,80} //Tamaño de campos definidos en F3H
		cAuxArch := "c_Moneda.csv"
		If File(cPath+cAuxArch)
			Processa( {|| f814ReadFile(cPath+cAuxArch, aTamCpo)}, STR0008, , .T. )
		Else
			MsgAlert(STR0014 + " " + cPath+cAuxArch)
		EndIf                                   	
	Endif
	
	/***	c_Pais	***/            
	cNomeArq := 'S009'         
	If !(F3H->(dbSeek(cFilF3H + cNomeArq)))
		aTabela := {}
		aTamCpo := {}
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo de países','01','Pais'    , 'Pais'        ,'C', 3, 0,'@!','NAOVAZIO()','','1'} )
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo de países','02','Descrip' , 'Descripción' ,'C', 50,0,'@!','NAOVAZIO()','','1'} )
		For nI := 1 To Len(aTabela) 	
			RecLock('F3H',.T.)
			Replace F3H_FILIAL With aTabela[nI][01]
			Replace F3H_CODIGO With aTabela[nI][02]
			Replace F3H_DESC   With aTabela[nI][03]
			Replace F3H_ORDEM  With aTabela[nI][04]	
			Replace F3H_CAMPOS With aTabela[nI][05]	
			Replace F3H_DESCPO With aTabela[nI][06]		
			Replace F3H_TIPO   With aTabela[nI][07]	
			Replace F3H_TAMAN  With aTabela[nI][08]	
			Replace F3H_DECIMA With aTabela[nI][09]		
			Replace F3H_PICTUR With aTabela[nI][10]		
			Replace F3H_VALID  With aTabela[nI][11]		
			Replace F3H_VERSAO With aTabela[nI][12]		
			Replace F3H_PESQ   With aTabela[nI][13]
			MsUnLock()
		Next nI
	Endif
                      
	If !(F3I->(dbSeek(cFilF3I + cNomeArq)))
		aTamCpo := {3,50} //Tamaño de campos definidos en F3H
		cAuxArch := "c_Pais.csv"
		If File(cPath+cAuxArch)
			Processa( {|| f814ReadFile(cPath+cAuxArch, aTamCpo)}, STR0009, , .T. ) 
		Else
			MsgAlert(STR0014 + " " + cPath+cAuxArch)
		EndIf                               	
	Endif
	
	/***	c_RegimenFiscal	***/ 
	cNomeArq := 'S010'                     
	If !(F3H->(dbSeek(cFilF3H + cNomeArq)))
		aTabela := {}
		aTamCpo := {}
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo de régimen fiscal','01','RegiFiscal' , 'RegimenFiscal' ,'C', 3, 0,'@!','NAOVAZIO()','','1'} )
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo de régimen fiscal','02','Descrip'    , 'Descripción'   ,'C', 80,0,'@!','NAOVAZIO()','','1'} )
		For nI := 1 To Len(aTabela) 	
			RecLock('F3H',.T.)
			Replace F3H_FILIAL With aTabela[nI][01]
			Replace F3H_CODIGO With aTabela[nI][02]
			Replace F3H_DESC   With aTabela[nI][03]
			Replace F3H_ORDEM  With aTabela[nI][04]	
			Replace F3H_CAMPOS With aTabela[nI][05]	
			Replace F3H_DESCPO With aTabela[nI][06]		
			Replace F3H_TIPO   With aTabela[nI][07]	
			Replace F3H_TAMAN  With aTabela[nI][08]	
			Replace F3H_DECIMA With aTabela[nI][09]		
			Replace F3H_PICTUR With aTabela[nI][10]		
			Replace F3H_VALID  With aTabela[nI][11]		
			Replace F3H_VERSAO With aTabela[nI][12]		
			Replace F3H_PESQ   With aTabela[nI][13]
			MsUnLock()
		Next nI
	Endif
                     
	If !(F3I->(dbSeek(cFilF3I + cNomeArq)))
		aTamCpo := {3,80} //Tamaño de campos definidos en F3H
		cAuxArch := "c_RegimenFiscal.csv"
		If File(cPath+cAuxArch)
			Processa( {|| f814ReadFile(cPath+cAuxArch, aTamCpo)}, STR0010, , .T. )       
		Else
			MsgAlert(STR0014 + " " + cPath+cAuxArch)
		EndIf                              	
	Endif
	
	/***	c_TipoDeComprobante	***/           
	cNomeArq := 'S011'         
	If !(F3H->(dbSeek(cFilF3H + cNomeArq)))
		aTabela := {}
		aTamCpo := {}
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo tipos de comprobante','01','TipoCompr' , 'TipoComprobante' ,'C', 1, 0,'@!','NAOVAZIO()','','1'} )
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo tipos de comprobante','02','Descrip'   , 'Descripción'     ,'C', 10,0,'@!','NAOVAZIO()','','1'} )
		For nI := 1 To Len(aTabela) 	
			RecLock('F3H',.T.)
			Replace F3H_FILIAL With aTabela[nI][01]
			Replace F3H_CODIGO With aTabela[nI][02]
			Replace F3H_DESC   With aTabela[nI][03]
			Replace F3H_ORDEM  With aTabela[nI][04]	
			Replace F3H_CAMPOS With aTabela[nI][05]	
			Replace F3H_DESCPO With aTabela[nI][06]		
			Replace F3H_TIPO   With aTabela[nI][07]	
			Replace F3H_TAMAN  With aTabela[nI][08]	
			Replace F3H_DECIMA With aTabela[nI][09]		
			Replace F3H_PICTUR With aTabela[nI][10]		
			Replace F3H_VALID  With aTabela[nI][11]		
			Replace F3H_VERSAO With aTabela[nI][12]		
			Replace F3H_PESQ   With aTabela[nI][13]
			MsUnLock()
		Next nI
	Endif
                     
	If !(F3I->(dbSeek(cFilF3I + cNomeArq)))
		aTamCpo := {1,10} //Tamaño de campos definidos en F3H
		cAuxArch := "c_TipoDeComprobante.csv"
		If File(cPath+cAuxArch)
			Processa( {|| f814ReadFile(cPath+cAuxArch, aTamCpo)}, STR0011, , .T. )       
		Else
			MsgAlert(STR0014 + " " + cPath+cAuxArch)
		EndIf                           	
	Endif
	
	/***	c_TipoRelacion	***/            
	cNomeArq := 'S012'         
	If !(F3H->(dbSeek(cFilF3H + cNomeArq)))
		aTabela := {}
		aTamCpo := {}
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo tipos relación CFDI','01','TipoRelac' , 'TipoRelac'   ,'C', 2, 0,'@!','NAOVAZIO()','','1'} )
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo tipos relación CFDI','02','Descrip'   , 'Descripción' ,'C', 60,0,'@!','NAOVAZIO()','','1'} )
		For nI := 1 To Len(aTabela) 	
			RecLock('F3H',.T.)
			Replace F3H_FILIAL With aTabela[nI][01]
			Replace F3H_CODIGO With aTabela[nI][02]
			Replace F3H_DESC   With aTabela[nI][03]
			Replace F3H_ORDEM  With aTabela[nI][04]	
			Replace F3H_CAMPOS With aTabela[nI][05]	
			Replace F3H_DESCPO With aTabela[nI][06]		
			Replace F3H_TIPO   With aTabela[nI][07]	
			Replace F3H_TAMAN  With aTabela[nI][08]	
			Replace F3H_DECIMA With aTabela[nI][09]		
			Replace F3H_PICTUR With aTabela[nI][10]		
			Replace F3H_VALID  With aTabela[nI][11]		
			Replace F3H_VERSAO With aTabela[nI][12]		
			Replace F3H_PESQ   With aTabela[nI][13]
			MsUnLock()
		Next nI
	Endif
                    
	If !(F3I->(dbSeek(cFilF3I + cNomeArq)))
		aTamCpo := {2,60} //Tamaño de campos definidos en F3H
		cAuxArch := "c_TipoRelacion.csv"
		If File(cPath+cAuxArch)
			Processa( {|| f814ReadFile(cPath+cAuxArch, aTamCpo)}, STR0012, , .T. ) 
		Else
			MsgAlert(STR0014 + " " + cPath+cAuxArch)
		EndIf                                 	
	Endif
	
	/***	c_UsoCFDI	***/            
	cNomeArq := 'S013'         
	If !(F3H->(dbSeek(cFilF3H + cNomeArq)))
		aTabela := {}
		aTamCpo := {}
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo uso de comprobantes','01','UsoCFDI' , 'UsoCFDI'     ,'C', 3, 0,'@!','NAOVAZIO()','','1'} )
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo uso de comprobantes','02','Descrip' , 'Descripción' ,'C', 90,0,'@!','NAOVAZIO()','','1'} )
		For nI := 1 To Len(aTabela) 	
			RecLock('F3H',.T.)
			Replace F3H_FILIAL With aTabela[nI][01]
			Replace F3H_CODIGO With aTabela[nI][02]
			Replace F3H_DESC   With aTabela[nI][03]
			Replace F3H_ORDEM  With aTabela[nI][04]	
			Replace F3H_CAMPOS With aTabela[nI][05]	
			Replace F3H_DESCPO With aTabela[nI][06]		
			Replace F3H_TIPO   With aTabela[nI][07]	
			Replace F3H_TAMAN  With aTabela[nI][08]	
			Replace F3H_DECIMA With aTabela[nI][09]		
			Replace F3H_PICTUR With aTabela[nI][10]		
			Replace F3H_VALID  With aTabela[nI][11]		
			Replace F3H_VERSAO With aTabela[nI][12]		
			Replace F3H_PESQ   With aTabela[nI][13]
			MsUnLock()
		Next nI
	Endif
                     
	If !(F3I->(dbSeek(cFilF3I + cNomeArq)))
		aTamCpo := {3,90} //Tamaño de campos definidos en F3H
		cAuxArch := "c_UsoCFDI.csv"
		If File(cPath+cAuxArch)
			Processa( {|| f814ReadFile(cPath+cAuxArch, aTamCpo)}, STR0013, , .T. ) 
		Else
			MsgAlert(STR0014 + " " + cPath+cAuxArch)
		EndIf                                  	
	Endif
	
	/***	c_FraccionArancelaria	***/            
	cNomeArq := 'S014'         
	If !(F3H->(dbSeek(cFilF3H + cNomeArq)))
		aTabela := {}
		aTamCpo := {}
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo Fraccion Arancelaria','01','FracAran' , 'FracAran'      ,'C', 8   , 0,'@!','NAOVAZIO()','','1'} )
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo Fraccion Arancelaria','02','UnidMedi' , 'Unidad Medida' ,'C', 2   , 0,'@!','NAOVAZIO()','','1'} )
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo Fraccion Arancelaria','03','Imp'      , 'Imp.'          ,'C', 5   , 0,'@!','','','1'} )
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo Fraccion Arancelaria','04','Exp'      , 'Exp.'          ,'C', 10  , 0,'@!','','','1'} )
		aAdd( aTabela, { cFilF3H,cNomeArq,'Catálogo Fraccion Arancelaria','05','Descrip'  , 'Descripción'   ,'C', 150 , 0,'@!','','','1'} )
		For nI := 1 To Len(aTabela) 	
			RecLock('F3H',.T.)
			Replace F3H_FILIAL With aTabela[nI][01]
			Replace F3H_CODIGO With aTabela[nI][02]
			Replace F3H_DESC   With aTabela[nI][03]
			Replace F3H_ORDEM  With aTabela[nI][04]	
			Replace F3H_CAMPOS With aTabela[nI][05]	
			Replace F3H_DESCPO With aTabela[nI][06]		
			Replace F3H_TIPO   With aTabela[nI][07]	
			Replace F3H_TAMAN  With aTabela[nI][08]	
			Replace F3H_DECIMA With aTabela[nI][09]		
			Replace F3H_PICTUR With aTabela[nI][10]		
			Replace F3H_VALID  With aTabela[nI][11]		
			Replace F3H_VERSAO With aTabela[nI][12]		
			Replace F3H_PESQ   With aTabela[nI][13]
			MsUnLock()
		Next nI
	Endif
                     
	If !(F3I->(dbSeek(cFilF3I + cNomeArq)))
		aTamCpo := {8,2,5,10,150} //Tamaño de campos definidos en F3H
		cAuxArch := "c_FraccionArancelaria.csv"
		If File(cPath+cAuxArch)
			Processa( {|| f814ReadFile(cPath+cAuxArch, aTamCpo)}, STR0013, , .T. ) 
		Else
			MsgAlert(STR0014 + " " + cPath+cAuxArch)
		EndIf                                  	
	Endif
	
Return

/*
Param1 - Nombre del archivo a procesar
Param2 - Tamaño de los campos (Configuración de Catálogos)
*/
Static Function f814ReadFile(cFile, aTamCpo)
Local nHandle  := 0
Local nFor     := 0
Local nX       := 0 
Local nY       := 0
Local cLinea   := ""
Local aLinea   := {}

	nHandle := FT_FUse(cFile)
	If nHandle != -1
	
		nX := 1
		FT_FGoTop()
		nFor := FT_FLastRec()
		ProcRegua(nFor)
		
		While !FT_FEOF()
			
			IncProc(Str(nX))
			cLinea := ""
			aLinea := {}
			aLinea := Separa(FT_FREADLN(),_SEPARADOR)
			
			If  Empty(aLinea)
				FT_FSKIP() 
				Loop
			Endif 		
			
			For nY := 1 To Len(aLinea)
				cLinea += PADR(Alltrim(aLinea[nY]), aTamCpo[nY], " ")
			Next
			
			RecLock('F3I',.T.)
				Replace F3I_FILIAL With cFilF3I
				Replace F3I_CODIGO With cNomeArq
				Replace F3I_SEQUEN With Strzero(nX,5)	
				Replace F3I_CONTEU With cLinea		
			MsUnLock()
			
			FT_FSKIP()
			nX++
		EndDo
		FT_FUSE()
	Else
		MsgAlert(STR0015 + " " + cFile)	
	EndIf
Return