#include 'protheus.ch'
#INCLUDE "TBICONN.CH"

/*
Programa responsável pelo sincronismo dos registros do cadastro de fardão e beneficiamento de fardinhos 
gerados no ambiente OFF-LINE para o ambiente ON-LINE.

Tabelas OFFLINE:
conjunto  	     - DXE
fardao    	     - DXL
fardos    	     - DXI
balanca x usu  - DX6
*/  
Function AGRA780()		
	Local aArea		:= GetArea()
	Local cID			:= ""
	Local cDate  		:= ""
	Local cMsg			:= ""
	local cBuff  		:= ""
	
	private aTabsOff	:= {"DXE","DXL","DX6"}//TODO voltar dx6
	private lFirst	:= .t.		
	Private cTPConect := "TCPIP" 						// Tipo de conexao que sera usada
	private aMsReport := {}

	If .NOT.(IsV12("12")) //-- Somente para versão 11 --//
	
	    AjustaSX1()											// Cria as Perguntas se nao Existirem no Banco de Dados
	
	EndIf
	
	if isblind()  
		SchedDef()										// Chama Pergunte pelo Schedule
	else
		if !Pergunte('AGRA780',.T.) 					// Chama e exibe perguntas
			return  
		endif
	endif   
	

	// Dados do servidor On-Line													
	Private cBDon				:= ALLTRIM(MV_PAR01) 	    // Comunicacao com BD Protheus On-Line. Usado na funcao //TCLINK.
	Private cIPSrvOn			:= ALLTRIM(MV_PAR02)		// IP do servidor de aplicacoes
	Private nPortTopOn			:= 7890  					// Porta TCP/IP do TOPCONNECT/DBAccess para aplicação On - LINE
	Private _ConnProtheus 		:= 0 						// Identificador numero da conexão
	Private cUB					:= ALLTRIM(MV_PAR05)		//Unidade de Beneficiamento	 													
	// Dados do servidor Off-Line

	Private cBDOff	    		:= ALLTRIM(MV_PAR03) 		// Comunicacao com BD Protheus OFF-Line. Usado na funcao //TCLINK.
	Private cIPSrvOff   		:= ALLTRIM(MV_PAR04) 		// IP do servidor de aplicacoes
	Private nPortTopOf   		:= 7890   					// Porta TCP/IP do TOPCONNECT/DBAccess para aplicação OFF - LINE
	Private _ConnOffline 		:= 0 						// Identificador numero da conexão
	Private aCamposOff			:= {}	
	private ntotaloff 			:= 0 

	TCCONTYPE(cTPConect)

	_ConnProtheus := TCLink(cBDon,cIPSrvOn,nPortTopOn)  	// conexao com Protheus On-line
	_ConnOffline  := TCLink(cBDOff,cIPSrvOff,nPortTopOf) // conexao com Protheus Off-line


	cPortOn := cValToChar(nPortTopOn)
	cPortOf := cValToChar(nPortTopOf)

	If _ConnProtheus < 0
		cMsg	:= "Erro ao tentar conexão com o banco de dados " + cBDon + " através do TopConnect/DBAcces localizado no servidor de aplicações: " + cIPSrvOn + " Porta TCP/IP" + cPortOn
		MsStatusReport(cMsg)
	ElseIf _ConnOffline < 0
		cMsg	:= "Erro ao tentar conexão com o banco de dados " + cBDOff + " através do TopConnect/DBAcces localizado no servidor de aplicações "+ cIPSrvOff + " Porta TCP/IP" + cPortOf
		MsStatusReport(cMsg)
	Else
		cMsg	:="Iniciando sincronizacao."
		MsStatusReport(cMsg)	

		//Cria/Atualiza Trigger 
		A780TRGON(aTabsOff)

		//Leva dados do protheus para o offline
		AGRIntgrOnOff(_ConnProtheus, _ConnOffline) 
		cMsg	:=	"Enviando dados para Protheus. "
		MsStatusReport(cMsg)			
		//Leva dados do offline para o protheus
		AGRIntgrOffOn( _ConnProtheus, _ConnOffline)
		
	EndIf

	PtStatusReport()
	
	TCSETCONN(_ConnOffline)
	TCSETCONN(_ConnProtheus)

	cMsg	:=	"Finalizada sincronizacao"
	MsStatusReport(cMsg)	
	RestArea( aArea )
Return( Nil )


Static Function SchedDef()

Return { "P", "AGRA780", "", {}, "" }



/**
** Função de Habilitação de Trigger
****/
Function A780TRGON( aTabs )
	Local nX     := 0
	Local cBanco := ""

	//conectando com o Protheus Online
	TCSETCONN(_ConnProtheus)

	cBanco := TcGetDB()

	For nX := 1 to Len(aTabs)
		A780TRGUPD( aTabs[nX], cBanco ) //Criação de Trigger
	Next nX

Return ( .t. )

/**
** Função de Criação de Triggers
****/
Function A780TRGUPD( cTab, cBanco )
	Local cBuffer	 := ""
	Local cMsg		 := ""
	Local cFil       := ""


	If cTab = "SB1"
		cFil := "B1_FILIAL"
	Else
		cFil := cTab + "_FILIAL"
	Endif	

	If cBanco $ "MSSQL"	
	
		cBuffer += " SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED " + Chr(10) + Chr(13) 
		cBuffer += " SET NOCOUNT ON " + Chr(10) + Chr(13) 
		cBuffer += " DECLARE "
		cBuffer += " @sdrop  nvarchar(4000), "
		cBuffer += " @sacao  varchar(6), "
		cBuffer += " 		@script varchar(8000),"
		cBuffer += " @tabs   varchar(8), " 
		cBuffer += " @lin    integer, "
		cBuffer += " @Prefix varchar(3), "
		cBuffer += "  	@CpoLgi varchar(10), "
		cBuffer += " @CpoLga varchar(10), "      
		cBuffer += " @nTab varchar(10), "
		cBuffer += " @Sufix varchar(3) " 
		cBuffer += " Select @Sufix = (Select MAX(RIGHT(name,3)) FROM sysobjects WHERE type = 'U' and LEFT(name,3) = '" + cTab + "')" +  Chr(10) + Chr(13) 
		cBuffer += " SET @script = '' " +  Chr(10) + Chr(13)         	
		cBuffer += " DECLARE cTabs insensitive cursor for ( Select name FROM sysobjects WHERE type = 'U' and LEFT(name,3) = '" + cTab + "')" +  Chr(10) + Chr(13)        
		cBuffer += " Open cTabs " + Chr(10) + Chr(13)
		cBuffer += " Fetch next from cTabs into @tabs " + Chr(10) + Chr(13)        
		cBuffer += " SET @lin = 1 " + Chr(10) + Chr(13)      
		cBuffer += " WHILE @@FETCH_STATUS = 0 " + Chr(10) + Chr(13)
		cBuffer += " BEGIN " + Chr(10) + Chr(13) 
		cBuffer += " 		IF EXISTS ( select 1 from sys.triggers where name = 'tr_' + @tabs + '_synctablet' ) " + Chr(10) + Chr(13) 
		cBuffer += "			set @sacao = 'alter'; "  + Chr(10) + Chr(13) 
		cBuffer += "		Else " + Chr(10) + Chr(13)
		cBuffer += "			set @sacao = 'create'; " + Chr(10) + Chr(13)
		cBuffer += "		select @Prefix = Left(@tabs,3) " + Chr(10) + Chr(13)
		cBuffer += "		select @CpoLgi = Case When Left(@Prefix,1) = 'S' Then Right(@Prefix,2)+'_USERLGI' Else @Prefix+'_USERGI' End " + Chr(10) + Chr(13)  		 		
		cBuffer += "		select @CpoLga = Case When Left(@Prefix,1) = 'S' Then Right(@Prefix,2)+'_USERLGA' Else @Prefix+'_USERGA' End " + Chr(10) + Chr(13)
		cBuffer += " 		Set @script = @sacao + ' trigger tr_' + @tabs + '_synctablet on ' + @tabs +' for insert, update' + Char(13) " + Chr(10) + Chr(13)
		cBuffer += " 		Set @script = @script + 'as' + char(13) " + Chr(10) + Chr(13)
		cBuffer += " 		Set @script = @script + '    declare @bit integer,' + char(13) " + Chr(10) + Chr(13)    
		cBuffer += " 		Set @script = @script + '            @field integer,' + char(13) " + Chr(10) + Chr(13) 
		cBuffer += " 		Set @script = @script + '            @char integer,' + char(13) " + Chr(10) + Chr(13)     	
		cBuffer += " 		Set @script = @script + '            @fieldname varchar(128),' + char(13) " + Chr(10) + Chr(13)      
		cBuffer += " 		Set @script = @script + '            @TableName varchar(128),' + char(13) " + Chr(10) + Chr(13)
		cBuffer += " 		Set @script = @script + '            @Prefix varchar(3),' + char(13) " + Chr(10) + Chr(13)        	
		cBuffer += " 		Set @script = @script + '            @Recno integer,' + char(13) " + Chr(10) + Chr(13)
		cBuffer += " 		Set @script = @script + '            @Delet varchar(1),' + char(13) " + Chr(10) + Chr(13)	      
		cBuffer += " 		Set @script = @script + '            @Oper integer,' + char(13) " + Chr(10) + Chr(13)     
		cBuffer += " 		Set @script = @script + '            @CpoLgi varchar(10),' + char(13) " + Chr(10) + Chr(13)
		cBuffer += " 		Set @script = @script + '            @CpoLga varchar(10),' + char(13) " + Chr(10) + Chr(13)	    
		cBuffer += " 		Set @script = @script + '            @UserLgi varchar(17),' + char(13) " + Chr(10) + Chr(13)     
		cBuffer += " 		Set @script = @script + '            @UserLga varchar(17),' + char(13) " + Chr(10) + Chr(13)     
		cBuffer += " 		Set @script = @script + '            @PKCols varchar(2) ,' + char(13) " + Chr(10) + Chr(13)    
		cBuffer += " 		Set @script = @script + '            @sql nvarchar(2000),' + char(13) " + Chr(10) + Chr(13)     
		cBuffer += " 		Set @script = @script + '            @par nvarchar(2000),' + char(13) " + Chr(10) + Chr(13)     
		cBuffer += " 		Set @script = @script + '            @qtd integer' + char(13) " + Chr(10) + Chr(13)     
		cBuffer += " 		Set @script = @script + '' + char(13) " + Chr(10) + Chr(13) 
		cBuffer += " 		Set @script = @script + '' + char(13) " + Chr(10) + Chr(13) 
		cBuffer += " 		Set @script = @script + '    if (select count(*) from inserted) > 1' + char(13) " + Chr(10) + Chr(13)     
		cBuffer += " 		Set @script = @script + '    begin' + char(13) " + Chr(10) + Chr(13)    	
		cBuffer += " 		Set @script = @script + '        return' + char(13) " + Chr(10) + Chr(13)    
		cBuffer += " 		Set @script = @script + '    end' + char(13)" + Chr(10) + Chr(13)     
		cBuffer += " 		Set @script = @script + '' + char(13) " + Chr(10) + Chr(13)     
		cBuffer += " 		Set @script = @script + '    if (select count(*) from deleted) > 1' + char(13) " + Chr(10) + Chr(13)    
		cBuffer += " 		Set @script = @script + '    begin' + char(13) " + Chr(10) + Chr(13)    	
		cBuffer += " 		Set @script = @script + '        return' + char(13) " + Chr(10) + Chr(13)    
		cBuffer += " 		Set @script = @script + '    end' + char(13) " + Chr(10) + Chr(13)    
		cBuffer += " 		Set @script = @script + '' + char(13) " + Chr(10) + Chr(13)     
		cBuffer += " 		Set @script = @script + '    select @TableName = object_name(parent_object_id) from sys.objects where object_id = @@PROCID' + char(13)" + Chr(10) + Chr(13)      
		cBuffer += " 		Set @script = @script + '    select @Prefix = Left(@TableName,3)' + char(13) " + Chr(10) + Chr(13)     
		cBuffer += " 		Set @script = @script + '    select @CpoLgi = Case When Left(@Prefix,1) = ''S'' Then Right(@Prefix,2)+''_USERLGI'' Else @Prefix+''_USERGI'' End' + char(13) " + Chr(10) + Chr(13)    	
		cBuffer += " 		Set @script = @script + '    select @CpoLga = Case When Left(@Prefix,1) = ''S'' Then Right(@Prefix,2)+''_USERLGA'' Else @Prefix+''_USERGA'' End' + char(13) " + Chr(10) + Chr(13)    
		cBuffer += " 		Set @script = @script + '' + char(13) " + Chr(10) + Chr(13)     
		cBuffer += " 		Set @script = @script + '    select D_E_L_E_T_ , R_E_C_N_O_'" + Chr(10) + Chr(13)     
		cBuffer += " 		if exists (select 1 from syscolumns where id = (object_id(@tabs)) and name = @CpoLgi) " + Chr(10) + Chr(13)    	
		cBuffer += " 			Set @script = @script + ' , ' + @CpoLgi " + Chr(10) + Chr(13)  
		cBuffer += " 		if exists (select 1 from syscolumns where id = (object_id(@tabs)) and name = @CpoLga) " + Chr(10) + Chr(13)	  	
		cBuffer += "			Set @script = @script + ' , ' + @CpoLga" + Chr(10) + Chr(13)
		cBuffer += "		set @script = @script + ' into #ins from inserted' + char(13)" + Chr(10) + Chr(13)	    	
		cBuffer += " 		Set @script = @script + '    select D_E_L_E_T_ , R_E_C_N_O_'" + Chr(10) + Chr(13)         	
		cBuffer += " 		if exists (select 1 from syscolumns where id = (object_id(@tabs)) and name = @CpoLgi) " + Chr(10) + Chr(13)        	
		cBuffer += " 			Set @script = @script + ' , ' + @CpoLgi" + Chr(10) + Chr(13)        
		cBuffer += " 		if exists (select 1 from syscolumns where id = (object_id(@tabs)) and name = @CpoLga) " + Chr(10) + Chr(13)     
		cBuffer += " 			Set @script = @script + ' , ' + @CpoLga " + Chr(10) + Chr(13)
		cBuffer += " 		set @script = @script + ' into #del from deleted' + char(13)" + Chr(10) + Chr(13)    
		cBuffer += " 		Set @script = @script + '' + char(13) " + Chr(10) + Chr(13)
		cBuffer += " 		Set @script = @script + '    --Operacao e Recno' + char(13) " + Chr(10) + Chr(13)	    	
		cBuffer += " 		Set @script = @script + '    If exists (select R_E_C_N_O_ from inserted) and not exists (Select R_E_C_N_O_ From Deleted)' + char(13) " + Chr(10) + Chr(13)    
		cBuffer += " 		Set @script = @script + '    begin' + char(13) " + Chr(10) + Chr(13)
		cBuffer += " 		Set @script = @script + '        Set @Oper = ''0''' " + Chr(10) + Chr(13)
		cBuffer += " 		Set @script = @script + '        Select @Recno = (Select R_E_C_N_O_ from inserted)' + char(13) " + Chr(10) + Chr(13)
		cBuffer += " 		Set @script = @script + '    end' + char(13) " + Chr(10) + Chr(13)			        
		cBuffer += " 		Set @script = @script + '    Else' + char(13) " + Chr(10) + Chr(13)
		cBuffer += " 		Set @script = @script + '    Begin' + char(13) " + Chr(10) + Chr(13)    
		cBuffer += " 		Set @script = @script + '         If Exists (Select R_E_C_N_O_ From Inserted) And Exists (Select R_E_C_N_O_ From Deleted)' + char(13) " + Chr(10) + Chr(13)    
		cBuffer += " 		Set @script = @script + '         Begin' + char(13) " + Chr(10) + Chr(13)    
		cBuffer += " 		Set @script = @script + '             Select @Delet = (Select D_E_L_E_T_ from inserted)' + char(13) " + Chr(10) + Chr(13)        
		cBuffer += " 		Set @script = @script + '             Select @Recno = (Select R_E_C_N_O_ from inserted)' + char(13) " + Chr(10) + Chr(13)
		cBuffer += " 		Set @script = @script + '             If @Delet = ''*''' + char(13) " + Chr(10) + Chr(13)
		cBuffer += " 		Set @script = @script + '                Set @Oper = ''2''' " + Chr(10) + Chr(13)
		cBuffer += " 		Set @script = @script + '             Else' + char(13) " + Chr(10) + Chr(13)
		cBuffer += " 		Set @script = @script + '                Set @Oper = ''1'''" + Chr(10) + Chr(13) 	 			    
		cBuffer += " 		Set @script = @script + '         end' + char(13) " + Chr(10) + Chr(13)
		cBuffer += " 		Set @script = @script + '         Else' + char(13) " + Chr(10) + Chr(13)
		cBuffer += " 		Set @script = @script + '         Begin' + char(13) " + Chr(10) + Chr(13)
		cBuffer += " 		Set @script = @script + '            If Not Exists (Select R_E_C_N_O_ From Inserted) And Exists (Select R_E_C_N_O_ From Deleted)' + char(13) " + Chr(10) + Chr(13)
		cBuffer += " 		Set @script = @script + '                Set @Oper = ''2''' " + Chr(10) + Chr(13)
		cBuffer += " 		Set @script = @script + '                Select @Recno = (Select R_E_C_N_O_ from Deleted)' + char(13) " + Chr(10) + Chr(13)		 		    
		cBuffer += " 		Set @script = @script + '         end' + char(13) " + Chr(10) + Chr(13)	 		    
		cBuffer += " 		Set @script = @script + '    end' + char(13) " + Chr(10) + Chr(13)
		cBuffer += " 		Set @script = @script + '' + char(13) " + Chr(10) + Chr(13)	       
		cBuffer += " 		Set @script = @script + '   select @PKCols = (select " + cFil + " from inserted)' + char(13) " + Chr(10) + Chr(13)
		cBuffer += " 		Set @script = @script + '   If @Oper = ''0''' + char(13) " + Chr(10) + Chr(13)
		cBuffer += " 		Set @script = @script + '   Begin' + char(13) " + Chr(10) + Chr(13)
		cBuffer += " 		Set @script = @script + '      Insert Into NKE'+@Sufix+' (NKE_FILIAL,NKE_TABLE,NKE_RECNUM,D_E_L_E_T_,R_E_C_N_O_) ' + char(13) " + Chr(10) + Chr(13)
		cBuffer += "  	Set @script = @script + '      values (@PKCols,''" + cTab + "'',@Recno,'' '',(Select IsNull(Max(R_E_C_N_O_)+1,1) from NKE'+@Sufix+'))' + char(13)	" + Chr(10) + Chr(13)
		cBuffer += "  	Set @script = @script + '   end' + char(13)	" + Chr(10) + Chr(13) 
		cBuffer += " 		Set @script = @script + '' + char(13) " + Chr(10) + Chr(13)							    
		cBuffer += " 		Set @script = @script + '   If @Oper = ''1''' + char(13) " + Chr(10) + Chr(13)	  
		cBuffer += " 		Set @script = @script + '   Begin' + char(13) " + Chr(10) + Chr(13)	
		cBuffer += " 		Set @script = @script + '      If not exists (select 1 from NKE'+@Sufix+' where D_E_L_E_T_ = '' '' and NKE_TABLE = ''" + cTab + "'' and NKE_RECNUM = @Recno)' + char(13) " + Chr(10) + Chr(13)	
		cBuffer += " 		Set @script = @script + '      Begin' + char(13) " + Chr(10) + Chr(13)	
		cBuffer += " 		Set @script = @script + '         Insert Into NKE'+@Sufix+' (NKE_FILIAL,NKE_TABLE,NKE_RECNUM,D_E_L_E_T_,R_E_C_N_O_) ' + char(13) " + Chr(10) + Chr(13)	
		cBuffer += " 		Set @script = @script + '         values (@PKCols,''" + cTab + "'',@Recno,'' '',(Select IsNull(Max(R_E_C_N_O_)+1,1) from NKE'+@Sufix+'))' + char(13)	" + Chr(10) + Chr(13)					    
		cBuffer += " 		Set @script = @script + '      end' + char(13) " + Chr(10) + Chr(13)	
		cBuffer += " 		Set @script = @script + '   end' + char(13) " + Chr(10) + Chr(13)	
		cBuffer += " 		Exec( @script ) " + Chr(10) + Chr(13)	 
		cBuffer += " 		SET @lin = @lin + 1 " + Chr(10) + Chr(13)	
		cBuffer += " 		Fetch next from cTabs into @tabs " + Chr(10) + Chr(13)				 	        
		cBuffer += " END " + Chr(10) + Chr(13)		
		cBuffer += " Close cTabs " + Chr(10) + Chr(13)		
		cBuffer += " Deallocate cTabs " + Chr(10) + Chr(13)	
		
		//cBuffer := ChangeQuery( cBuffer )
		If TCSqlExec( cBuffer ) < 0
			cMsg += "Falha ao atualizar Triggers da " + cTab 
			cMsg += TcSqlError() 
		Else
			cMsg += "Triggers da " + cTab + " atualizadas com Sucesso ! "
			cMsg += TcSqlError() 
		EndIf
		
		If !Empty(cMsg)
			ConOut( cMsg )	
		EndIf
	
	ElseIf cBanco $ "ORACLE"
		cBuffer += " CREATE OR REPLACE TRIGGER TRG_" + RetSqlName(cTab) + " " + Chr(10) + Chr(13)	 
		cBuffer += "  AFTER INSERT OR UPDATE ON " + RetSqlName(cTab)  + " " + Chr(10) + Chr(13)	  	  
		cBuffer += "  FOR EACH ROW " + Chr(10) + Chr(13) 
		cBuffer += " DECLARE " + Chr(10) + Chr(13)
		cBuffer += "    recnum number; " + Chr(10) + Chr(13)
		cBuffer += "    recnke number; " + Chr(10) + Chr(13)
		cBuffer += "    codunb VARCHAR(2); " + Chr(10) + Chr(13)			
		cBuffer += " BEGIN " + Chr(10) + Chr(13)
		cBuffer += "     recnum  := :new.R_E_C_N_O_; "  + Chr(10) + Chr(13)				
		cBuffer += "     BEGIN "  + Chr(10) + Chr(13)
		cBuffer += " 	      Select NVL(R_E_C_N_O_, 0) into recnke from " + RetSqlName('NKE') + " where NKE_FILIAL = :new." + cFil + " and NKE_TABLE = '" + cTab +"' and NKE_RECNUM = recnum; "	 + Chr(10) + Chr(13)	    
		cBuffer += "     EXCEPTION  " + Chr(10) + Chr(13)     
		cBuffer += "		   WHEN NO_DATA_FOUND THEN	" + Chr(10) + Chr(13)    
		cBuffer += "				recnke := 0;  " + Chr(10) + Chr(13)    
		cBuffer += "	   END; " + Chr(10) + Chr(13) 

		DO CASE
			Case	cTab = "DXL" 
			cBuffer += "     codunb  := :new.DXL_CODUNB; "  + Chr(10) + Chr(13)
			cBuffer += "     IF recnke = 0 and :new.DXL_STATUS = '3'  AND codunb <> ' 'THEN " + Chr(10) + Chr(13)  
			Case	cTab = "DXE" 	
			cBuffer += "     IF recnke = 0 THEN " + Chr(10) + Chr(13)  
			cBuffer += "     codunb  := :new.DXE_UBA; "  + Chr(10) + Chr(13) 
			OTHERWISE
			cBuffer += "     IF recnke = 0 THEN " + Chr(10) + Chr(13)  
		ENDCASE

		cBuffer += "         INSERT INTO " + RetSqlName('NKE') + " " + Chr(10) + Chr(13)
		If cTab = "DX6"
			cBuffer += "         (NKE_FILIAL,NKE_TABLE,NKE_RECNUM,R_E_C_N_O_) " + Chr(10) + Chr(13)
			cBuffer += "         VALUES (:new." + cFil + ", '" + cTab +"', recnum,	(Select NVL(Max(R_E_C_N_O_)+1,1) from " + RetSqlName('NKE') + ")); " + Chr(10) + Chr(13)
		Else         
			cBuffer += "         (NKE_FILIAL,NKE_TABLE,NKE_RECNUM,R_E_C_N_O_,NKE_CODUNB) " + Chr(10) + Chr(13)
			cBuffer += "         VALUES (:new." + cFil + ", '" + cTab +"', recnum,	(Select NVL(Max(R_E_C_N_O_)+1,1) from " + RetSqlName('NKE') + "),codunb); " + Chr(10) + Chr(13)
		Endif        

		cBuffer += "     END IF; " + Chr(10) + Chr(13)    
		cBuffer += " END; " + Chr(10) + Chr(13)

		If TCSqlExec( cBuffer ) < 0
			cMsg += "Falha ao atualizar Triggers da " + cTab 
			cMsg += TcSqlError()
			MsStatusReport(cMsg) 
		endif
	Endif
Return (  )



/**
** Função de Integração de Banco Online (Protheus) com Offline (MySQL)
** -> As informações das tabelas DX5, DX6, DXC, DXE e DXL são buscas no banco online e atualizadas no
**    offline 
****/
Static Function AGRIntgrOnOff(_ConnProtheus, _ConnOffline)
	Local 	nX			:= 0
	Local 	cAlias		:= ""	
	Local 	lRet		:= .T.
	Local 	cTable		:= ""
	Local	ntotal		:= 0
	Local 	cquery		:=""
	Local   aDel        := {}
	private aArr
	
	
	//conectando com o Protheus Online
	TCSETCONN(_ConnProtheus)
		
	//TODO Deleta primeiramente todos os registros de beneficiamentos que estão para integrar e já estão iniciados 
	aDel := AGRValRomPROT()
	
	For nX := 1 To Len(aDel)
		AGRNKEDelON(aDel[nX][1], aDel[nX][2])
	Next nX

	//TODO  pensar em um solução melhor!
	For nX := 1 To Len(aTabsOff)
	
		aArr  := AGRNKELoadBaseOn(aTabsOff[nX])
	
		ASORT(aArr,,,{ |x,y| x[1] < y[1]})
	
		if (Len(aArr) > 0)
			While (Len(aArr) > 0)
				DO CASE
					Case	Ascan(aArr,{|x| x[1] = "DXL"}) > 0
						cTable := "DXL" 
						cAlias:= AGRLoadBaseOn("DXL")
						(cAlias)->(dbEval({|| ntotal++ }))
					Case Ascan(aArr,{|x| x[1] = "DXE"}) > 0	
						cTable := "DXE"
						cAlias:= AGRLoadBaseOn("DXE"," DXE_UBA = '"+cUB+"' " )
						(cAlias)->(dbEval({|| ntotal++ }))
					Case Ascan(aArr,{|x| x[1] = "DX6"}) > 0	
						cTable := "DX6"
						cAlias:= AGRLoadBaseOn("DX6")
						(cAlias)->(dbEval({|| ntotal++ }))	
					OTHERWISE
					aArr := {}
					
				ENDCASE
	
				If !Empty(cAlias) 
					(cAlias)->(DbGoTop())
					While (cAlias)->(!Eof())
						Begin Transaction
							TCSETCONN(_ConnProtheus)
							//Grava os registros na base Offline.
							lRet:= AGRUpdateOff(cAlias, cTable, _ConnProtheus, _ConnOffline)
						End Transaction
						If lRet
							TCSETCONN(_ConnProtheus) 
							Begin Transaction
								If !Empty(cTable)  
									AGRNKEDelON(cTable, (cAlias)->RECNO )
								Endif	
							End Transaction	
						else 
							ntotal--
						EndIf
						TCSETCONN(_ConnProtheus) 
						(cAlias)->(DbSkip())
					EndDo
					(cAlias)->(DbCloseArea())
				else	
					cMsg	:= "total de dados da "+cTable+" enviado: "+cvaltochar(ntotal)	
					MsStatusReport(cMsg)
				Endif	
			EndDo	
		else
			cMsg	:= "Nao ha dados para ser enviado  para offline. "+aTabsOff[nX]	
			MsStatusReport(cMsg)
		endif	
	Next nX	
	
Return ()


Static Function AGRValRomPROT()
	
	Local cQryNKE	:= ""
	Local cQryDXL   := ""
	Local cAliasNKE := ""
	Local cAliasDXL := ""
	Local aRet      := {}
		
	cAliasNKE := GetNextAlias( )
	cAliasDXL := GetNextAlias( )
	//Seleciona os registros que ainda não foram sincronizados
	
	If Select(cAliasNKE) > 0
		(cAliasNKE)->(dbCloseArea())
	EndIf
			
	cQryNKE := " Select * From " + RetSqlName("NKE") + " NKE " 
	cQryNKE += " Where NKE.D_E_L_E_T_ = ' ' "
	cQryNKE += "   And NKE.NKE_TABLE = 'DXL' "
	
	cQryNKE := ChangeQuery( cQryNKE )
	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQryNKE ), cAliasNKE, .F., .T. )
	DbGoTop()
	
	While (cAliasNKE)->(!Eof())
	
		cQryDXL := " Select * From " + RetSqlName('DXL') + " DXL "
		cQryDXL += " LEFT JOIN " + RetSqlName('DXI') + " DXI ON DXI.D_E_L_E_T_ = ' ' "
		cQryDXL += " And DXI.DXI_FILIAL = DXL.DXL_FILIAL "
		cQryDXL += " And DXI.DXI_FARDAO = DXL.DXL_CODIGO "
		cQryDXL += " And DXI.DXI_SAFRA  = DXL.DXL_SAFRA  "
		cQryDXL += " And DXI.DXI_LJPRO  = DXL.DXL_LJPRO  "
		cQryDXL += " And DXI.DXI_FAZ    = DXL.DXL_FAZ    "
		cQryDXL += " And DXL.D_E_L_E_T_ = ' ' "
		cQryDXL += " And DXL.DXL_FILIAL = '" + xFilial('DXL') + "'"
		cQryDXL += " And DXL.R_E_C_N_O_ = " + cValToChar((cAliasNKE)->NKE_RECNUM)
				
		cQryDXL := ChangeQuery( cQryDXL )
		dbUseArea( .T., "TOPCONN", TcGenQry( , , cQryDXL ), cAliasDXL, .F., .T. )
		DbGoTop()		
								
		If !(cAliasDXL)->(Eof())
			aAdd( aRet, {"DXL", (cAliasDXL)->R_E_C_N_O_} )
		Endif				
						
		(cAliasDXL)->(DbCloseArea())
		dbSelectArea(cAliasNKE)
		(cAliasNKE)->(dbSkip())
	EndDo
	
	(cAliasNKE)->(DbCloseArea())
	
Return (aRet)


/*---------------------------------------------------------------------**/

/****
**
** Função de Integração de Banco Offline (MySQL) com Online (Protheus)
** -> As informações das tabelas DXL e DXI são buscadas no banco offline, atualizadas no 
**    online e após isso, são deletas do banco offline
****/
Static Function AGRIntgrOffOn( _ConnProtheus, _ConnOffline)
	Local nX		:= 0
	Local cAlias	:= ""
	local lRet   	:=	.T.	
	local aTabs  	:= {"DXI","DXL"}	
	Local lFound	:= .f.


	For nX := 1 to Len( aTabs )	
		ntotaloff := 0
		//conectando com o Protheus Off-Line
		TCSETCONN(_ConnOffline)

		//Verifica se existem registros para ser importados para a base On-line
		cAlias:= AGRLoadReg(aTabs[nX])

		(cAlias)->(dbEval({|| ntotaloff++ }))

		(cAlias)->(DbGoTop())
		While (cAlias)->(!Eof())
		
				//Verifica se fardão já foi beneficiado no protheus caso foi deleta fardos e fardão do off
				lRet := VlFardao(cAlias,aTabs[nX])
				
				//Importa os resgistro para a base On-Line 
				Iif (lRet,lRet:= AGRUpdate(cAlias, aTabs[nX]),) //Grava os registros na base On-Line.,
				
				If lRet			
					//Deleta os registros sincronizados da base Offline								
					cDel := "DELETE "+Iif(aTabs[nX] == "DXL","FARDAO","FARDO")+" FROM " + Iif(aTabs[nX] == "DXL","FARDAO","FARDO")						
					If aTabs[nX] == "DXL"
						cDel += " WHERE  codFILIAL = '"+xFilial(aTabs[nX])+"'"
						cDel += " AND STATUSFARDAO = 'BENEFICIADO'"
						cDel += "AND FARDAO  = '"+Alltrim((cAlias)->FARDAO)+"' "
					else						
						cDel += " inner join FARDAO f on f.FARDAO =  FARDO.FARDAO_FARDAO "	
						cDel += " WHERE  FARDO.etiqueta= '"+alltrim((cAlias)->&(acamposOff[6]))+"' AND FARDO.codFILIAL = '"+xFilial(aTabs[nX])+"'"
						cDel += "  AND FARDO.codSafra = '"+alltrim((cAlias)->&(acamposOff[2]))+"' " 

						//verifica se fardo foi deletado no banco online 
						TCSETCONN(_ConnProtheus)			
						dbSelectArea("DXI")
						Set Delete OFF								
						dbSetOrder(1)										
						if (dbSeek(xFilial("DXI")+PadR(alltrim((cAlias)->&(acamposOff[2])),TamSx3(("DXI_SAFRA"))[1])+ PadR(alltrim((cAlias)->&(acamposOff[6])),TamSx3(("DXI_ETIQ"))[1])))
							if ! Deleted () 												
								cDel += " AND STATUSFARDAO = 'BENEFICIADO'"	
							endif
						endif	
						Set Delete ON					
					Endif
					// conectando com o Protheus Off-Line
					TCSETCONN(_ConnOffline)		
					TcSqlExec(cDel)
				else 
					ntotaloff --
				EndIf
			(cAlias)->(DbSkip())
		EndDo
		(cAlias)->(DbCloseArea())
		
		if ntotaloff > 0
			cMsg	:="Total de  registro da "+aTabs[nX]+"  enviado "+cValToChar(ntotaloff)
			MsStatusReport(cMsg)
		endif	
	Next nX

Return ()
/**----------------------------------------------------------------------------**/


/****
**
** Função para carregamento dos registros da base OFF-LINE
**
****/
Static Function AGRLoadReg(cTab)
	Local cQry		  := ""
	Local cAliasQry := ""

	cAliasQry:= GetNextAlias()
	
	If Select(cAliasQry) > 0
		(cAliasQry)->(dbCloseArea())
	EndIf
	
	
	if (cTab == "DXL")		
		//Seleciona os registros que ainda não foram sincronizados
		cQry := "SELECT CODFILIAL,FARDAO,PERCENTUAL,STATUSFARDAO,CODFAZENDA,CODPRODUTO,CODLOJA,"
		cQry += "CODPRODUTOR,CODSAFRA,CODVARIEDADE,CONJUNTO_COD AS CONJUNTO,PESOLIQUIDO AS PESO"
		cQry += " FROM FARDAO " 		
	ELSEIF (cTab == "DXI")   
		//Seleciona os registros que ainda não foram sincronizados
		cQry := "SELECT etiqueta as etiqueta,codfilial,constelado,"
		cQry += "date_format(data,'%Y%m%d') as data,date_format(data,'%H:%i') as hora,fardo,pesobruto," //FORMATO NACIONAL
		cQry += "pesoliquido,prensa,conjunto_cod AS CONJUNTO ,fardao_fardao AS FARDAO ,codsafra,turno_cod,codproduto as produto,codvariedade,"
		cQry += "codprodutor_codprodutor as codprodutor,codprodutor_codloja as codloja,codfazenda,codusuario,codUBA"
		cQry += " FROM fardo "
	endif 

	cQry := ChangeQuery( cQry )

	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )
	DbGoTop()

Return(cAliasQry)
/**-------------------------------------------------------------**/

/****
**
** Função para o carregamento dos registros da base ONLINE
**
****/
Static Function AGRLoadBaseOn(cTab)
	Local cQry		  := ""
	Local cAliasQry := ""
	Local nX        := 0
	Local lFirst	  := .t.

	TCSETCONN(_ConnProtheus)	

	cAliasQry:= GetNextAlias( )
	
	If Select(cAliasQry) > 0
		(cAliasQry)->(dbCloseArea())
	EndIf
	
	DO CASE
		CASE cTab = "SB1"
			cQry := "SELECT DISTINCT SB1.R_E_C_N_O_ RECNO, B1_FILIAL,B1_COD,B1_DESC FROM "
			cQry += RetSqlName(cTab) +" "+ cTab
			cQry += " WHERE B1_FILIAL = '"+ALLTRIM(xFilial(cTab)) +"'"
		CASE cTab = "DX8"
			cQry := "SELECT DX8.R_E_C_N_O_ RECNO , * FROM "
			cQry += RetSqlName(cTab) +" "+ cTab
			cQry += " LEFT JOIN "+RetSqlName('CC2')+" CC2 ON DX8_COD_MU=CC2_CODMUN AND DX8_EST=CC2_EST"
			cQry += " WHERE " + cTab + "_FILIAL = '"+xFilial(cTab)+"'"
			cQry += " AND DX8.D_E_L_E_T_ = ' ' "	
		CASE cTab = "DX6"
			cQry := "SELECT DX6.R_E_C_N_O_ RECNO,DX6_CODUSU, DX6_CODBAL, DX6_MODAL, DX5_TIPVEL, DX5_NBITDA, "
			cQry += "DX5_DESCRI, DX5_CONFLU, DX5_MARCA, DX5_MODELO, DX5_TIPPAR, DX6_FILIAL, "
			cQry += "DX5_TIPPOR, DX5_STATUS, DX5_NBITPA, DX5_TIMOUT"
			cQry += " FROM " + RetSqlName(cTab)+" DX6 " 
		    cQry += " LEFT JOIN " + RetSqlName('DX5') +" DX5 ON DX6_CODBAL=DX5_CODIGO  and DX6_FILIAL = DX5_FILIAL "
			cQry += " WHERE DX6_FILIAL = '"+xFilial(cTab)+"' AND DX6.D_E_L_E_T_ <> '*' "	
		OTHERWISE 
			cQry := "SELECT (R_E_C_N_O_) RECNO, " + cTab + ".* FROM "
			cQry += RetSqlName(cTab) +" "+ cTab
			cQry += " WHERE " + cTab + "_FILIAL = '"+xFilial(cTab)+"'"
	ENDCASE

	If Len(aArr) >= 1
		For nX := Len(aArr) To 1 Step -1	
			If aArr[nX][1] = cTab
				If lFirst
					cQry += " AND ("+cTab+".R_E_C_N_O_ = " + cValToChar(aArr[nX][2])
					lFirst := .f.
				Else
					cQry += " OR "+cTab+".R_E_C_N_O_ = " + cValToChar(aArr[nX][2]) 
				Endif
				ADEL(aArr, nX)
				ASIZE(aArr, Len(aArr)-1)
			Endif
		Next 

		If !lFirst
			cQry += " )"	
		Endif	
	Endif

	cQry += " AND "+cTab+".D_E_L_E_T_ = ' ' "
	cQry := ChangeQuery( cQry )

	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )
	DbGoTop()
		
Return(cAliasQry)


/****
**
** Função para o eliminação dos registros da tabela NKE da base ONLINE
**
****/
Static Function AGRNKEDelON( cTable, nRecNum )
	Local cQry		  := ""
	Local nRet      := 0

	//Seleciona os registros que ainda não foram sincronizados
	cQry := "DELETE FROM "
	cQry += RetSqlName("NKE") 
	cQry += " WHERE NKE_FILIAL = '"+xFilial('NKE')+"'"
	cQry += " AND NKE_TABLE  = '" + cTable + "'"
	cQry += " AND NKE_RECNUM = " + cValToChar(nRecNum)

	if !Empty(cUB) .And. cTable <> "DX6"
		cQry += " AND NKE_CODUNB = '"+cUB+"' "
	endif	
	nRet := TcSqlExec(cQry)

	If nRet < 0
		cMsg	:= "Não foi possível deletar o registro de integracao da " + cTable
		MsStatusReport(cMsg)
	Endif

Return( )
/**------------------------------------------------------------**/		

/****
**
** Função para o carregamento dos registros da tabela NKE da base ONLINE
**
****/
Static Function AGRNKELoadBaseOn(cTab)
	Local cQry		  := ""
	Local cAliasQry := ""
	Local aRet      := {}
	dbSelectArea('NKE')	
	//TODO verificar  as tabela compartilhadas, controle por filial, quais filias existem e quais já  foram sincronizadas, para assim poder deletar o  dado na nke
	cAliasQry:= GetNextAlias( )
	//Seleciona os registros que ainda não foram sincronizados
	
	If Select(cAliasQry) > 0
		(cAliasQry)->(dbCloseArea())
	EndIf
	
	cQry := "SELECT * FROM "
	cQry += RetSqlName("NKE") 
	cQry += " WHERE NKE_FILIAL = '"+xFilial("NKE")+"'"
	cQry += " AND D_E_L_E_T_ = ' ' AND NKE_TABLE = '"+cTab+"'"

	if !Empty(cUB) .and. cTab = 'DXL'
		cQry += " AND (NKE_CODUNB = '"+cUB+"') "
	endif	

	cQry := ChangeQuery( cQry )

	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )
	DbGoTop()

	While (cAliasQry)->(!Eof())

		aAdd( aRet, {(cAliasQry)->NKE_TABLE, (cAliasQry)->NKE_RECNUM} )

		(cAliasQry)->(DbSkip())

	EndDo

	(cAliasQry)->(DbCloseArea())
	
	//TODO  Ideia - cria opção para havar em um campo de historico na nke os dados que estão sem UNB

Return(aRet)



/****
**
** Função para gravação dos registro na base ONLINE
**
****/
Static Function AGRUpdate(cAlias, cTab)
	Local aArea 	     	:= GetArea()
	Local aChave	      	:= {}
	Local cStatusFardao 	:= ""
	Local aChaveOff     	:= {}
	Local aCampos       	:= {}

	Local nX, nY	    	:= 0
	Local cChave	    	:= ""
	Local cSeek				:= ""
	Local lRet		    	:= .T.
	Local cAliasBenef 		:= ""	
	
	TCSETCONN(_ConnProtheus)
				
	If (cTab == "DXL")
		//INDEX =  DXL_FILIAL+DXL_CODIGO+DXL_SAFRA+DXL_PRDTOR+DXL_LJPRO+DXL_FAZ		
		aChaveOff   := {"codFilial","FARDAO","codSafra","codProdutor","codLoja","codFazenda"}
		aCamposOff  := {"codFilial","FARDAO","STATUSFARDAO","PERCENTUAL" ,"codFazenda","codProdutor","codSafra","codVariedade","CONJUNTO",""}
		aCampos	 	:= {"DXL_FILIAL","DXL_CODIGO", "DXL_STATUS","DXL_RDMTO","DXL_FAZ","DXL_PRDTOR","DXL_SAFRA","DXL_CODVAR","DXL_CODCNJ","DXL_DTBEN"}
		cAliasBenef := DtBenefiFardo(cAlias)
	Else 
		//INDEX = DXI_FILIAL+DXI_SAFRA+DXI_ETIQ
		aChaveOff 	:= {"codFilial","CODSAFRA","ETIQUETA"}
		aCamposOff  := {"codFilial","CODSAFRA","FARDO","CONSTELADO","DATA","ETIQUETA","PESOBRUTO","PESOLIQUIDO","FARDAO","CONJUNTO","PRENSA","PRODUTO","CODVARIEDADE","CODPRODUTOR","CODLOJA","CODFAZENDA","HORA","TURNO_COD","CODUSUARIO","CODUBA"}		
		aCampos	 	:= {"DXI_FILIAL","DXI_SAFRA","DXI_CODIGO","DXI_COSTEL","DXI_DATA","DXI_ETIQ","DXI_PSBRUT","DXI_PSLIQU","DXI_FARDAO","DXI_CODCNJ","DXI_PRENSA","DXI_CODPRO","DXI_CODVAR","DXI_PRDTOR","DXI_LJPRO","DXI_FAZ","DXI_HORA","DXI_CODTUR","DXI_CODUSU","DXI_CODUNB"}
	Endif
				
	
	dbSelectArea(cTab)
	dbSetOrder( 1 )

	cChave := (cTab)->(IndexKey())
	aChave := StrTokArr(cChave,"+")

	For nY := 1 To (Len(aChave))
		cSeek += PadR( (cAlias)->&(aChaveOff[nY]),TamSx3((aChave[nY]))[1])
	Next nY


	BEGIN TRANSACTION  
			
		If DbSeek(cSeek) //Busca o registro
				RecLock(cTab,.F.)
		Else
			IF (cTab = "DXI") 
				RecLock(cTab,.T.)
			endif	
		EndIf

		if lRet
			For nX:= 1 To Len(aCampos) 
				if ((aCampos[nX]) ==  "DXL_DTBEN")										
					If !(cAliasBenef)->(Bof()) .And. !(cAliasBenef)->(Eof())
						vVetRet := ARGULTMDHCALE(sTod((cAliasBenef)->DXI_DATA) ,(cAliasBenef)->DXI_CODTUR)
						cHoraIT := vVetRet[2]
						dDataTu := If( (cAliasBenef)->DXI_HORA < cHoraIT, sTod((cAliasBenef)->DXI_DATA)-1,sTod((cAliasBenef)->DXI_DATA) )						
						Replace &("DXL_DTBEN")  With dDataTu				
						Replace &("DXL_CODTUR") With (cAliasBenef)->&("DXI_CODTUR")						
					endif	     
				Elseif  Valtype(&(aCampos[nX])) == "D" .And. ValType((cAlias)->&(aCamposOff[nX])) == "C"
					Replace &(aCampos[nX]) With sTod((cAlias)->&(aCamposOff[nX]))
				Elseif ((aCamposOff[nX]) ==  "CONSTELADO")					
					Replace &(aCampos[nX]) With Iif((cAlias)->&(aCamposOff[nX]) == 0,"1","2")			
				Elseif ((aCampos[nX]) ==  "DXL_STATUS")		
						DO case
							case AllTrim((cAlias)->&(aCamposOff[nX])) == "PREVISTO"
								cStatusFardao := "1"		
							case AllTrim((cAlias)->&(aCamposOff[nX])) == "EMROMANEIO"
								cStatusFardao := "2"		
							case AllTrim((cAlias)->&(aCamposOff[nX])) == "DISPONIVEL"
								cStatusFardao := "3"		
							case AllTrim((cAlias)->&(aCamposOff[nX])) == "EMBENEFICIAMENTO"
								cStatusFardao := "4"
							case AllTrim((cAlias)->&(aCamposOff[nX])) == "BENEFICIADO" 	
								cStatusFardao := "5"
							case AllTrim((cAlias)->&(aCamposOff[nX])) == "FINALIZADO" 	
								cStatusFardao := "6"
						EndCase						
						Replace &(aCampos[nX]) With cStatusFardao	
				Elseif ( (aCampos[nX]) == "DXL_PSLIQU" ) 
					//TODO Arredonda peso liquido para evitar problemas de estouro na conversão
					Replace &(aCampos[nX]) With Round((cAlias)->&(aCamposOff[nX]),2)
				Elseif ( (aCampos[nX]) == "DXI_PSBRUT" ) .or. ( (aCampos[nX]) == "DXI_PSLIQU" ) 
					// Arredonda peso bruto ou liquido da dxi para evitar problemas de estouro na conversão
					Replace &(aCampos[nX]) With VAL(str(Round((cAlias)->&(aCamposOff[nX]),2),6,2))						 															 				
				Else
					Replace &(aCampos[nX]) With (cAlias)->&(aCamposOff[nX])
				EndIf	
			Next nX
			
			 MsUnlock()
		endif	
		
	END TRANSACTION	

	RestArea(aArea)
Return(lRet)

/****
**
** Função para o carregamento dos registros da base ONLINE
**
****/
Static Function DtBenefiFardo(cAlias)
	Local cQry		  := ""
	Local cAliasQry := ""
	local ncount := 0 
	TCSETCONN(_ConnProtheus)

	cAliasQry:= GetNextAlias( )
	If Select(cAliasQry) > 0
		(cAliasQry)->(dbCloseArea())
	EndIf
	//Seleciona os registros que ainda não foram sincronizados
	cQry := "SELECT MIN(DXI.DXI_DATA) DXI_DATA,MIN(DXI.DXI_HORA) DXI_HORA,  DXI_CODTUR  FROM "
	cQry += RetSqlName("DXI") +" DXI "
	cQry += " WHERE DXI_FILIAL = '"+xFilial("DXI")+"'"
	cQry += " AND D_E_L_E_T_ = ' ' and DXI_FARDAO = '"+Alltrim((cAlias)->&("FARDAO"))+"'"
	cQry += "group by DXI.DXI_DATA, DXI.DXI_HORA, DXI_CODTUR"
	cQry += "order by MIN(DXI.DXI_DATA), MIN(DXI.DXI_HORA) "
	cQry := ChangeQuery( cQry )

	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .T., .T. )	
	DbGoTop()	

Return(cAliasQry)


/*	/**-------------------------------------------------------------------**/

/***
**
** Função para a gravação dos registros na base OFFLINE
**
**/

Static Function AGRUpdateOff (cAlias, cTab, _ConnProtheus, _ConnOffline)
	Local aArea 	      	:= GetArea()
	Local nSql          	:= 0
	Local cStatusFardao 	:= ""	
	Local NomeEmpresa 	:= FWEmpName(cEmpAnt)
	Local lRetorno       := .t.
	Local cOperacao		:= ""	
	Local cStatement 		:= ""
	//Conecta com o off-line

	If cTab == "DXE"
		cDXFAlias := AGRDXFLoadBaseOn("DXF",(cAlias)->DXE_CODIGO)			
		cDXCAlias := AGRDXCLoadBaseOn("DXC",(cAlias)->DXE_CODIGO)
		cProdAlias := AGRRecNOSB1LoadBaseOn("SB1",(cAlias)->DXE_CODPRO)
		If !(AGRFindOff("conjunto"," WHERE codConjunto = '" + cValToChar((cAlias)->DXE_CODIGO) + "'"	 ))
			cOperacao := "I"
			cStatement := "INSERT INTO conjunto(codFilial,codConjunto,codSAI,codUBA,descricao,empresa,percentualDeRendimento,pesoAdicional,pesoMaximo,pesoMinimo,codProduto)
			cStatement += "VALUES ("
			cStatement += "'" + cValToChar((cAlias)->DXE_FILIAL)  	+ "',"
			cStatement += "'" + cValToChar((cAlias)->DXE_CODIGO)  	+ "',"
			cStatement += "'" + cValToChar((cAlias)->DXE_CODSAI)  	+ "',"
			cStatement += "'" + cValToChar((cAlias)->DXE_UBA)     	+ "',"
			cStatement += "'" + cValToChar((cAlias)->DXE_DESCRI) 	+ "',"
			cStatement += "'" + cValToChar(NomeEmpresa)			  	+ "',"		
			cStatement += "'" + cValToChar((cDXCAlias)->DXC_PERC) 	+ "',"
			cStatement += "'" + cValToChar((cAlias)->DXE_PSBAL)    + "',"
			cStatement += "'" + cValToChar((cAlias)->DXE_PSMAX) 	+ "',"
			cStatement += "'" + cValToChar((cAlias)->DXE_PSMIN)    + "',"
			cStatement += "'" + cValToChar((cAlias)->DXE_CODPRO) 	+ "')"		
		else	
			cOperacao := "U"
			cStatement := "UPDATE conjunto SET "
			cStatement += "codSai = '" + cValToChar((cAlias)->DXE_CODSAI) + "',"
			cStatement += "codUBA = '" + cValToChar((cAlias)->DXE_UBA) + "',"
			cStatement += "descricao = '" + cValToChar((cAlias)->DXE_DESCRI) + "',"
			cStatement += "empresa = '" + cValToChar(NomeEmpresa) + "',"				
			cStatement += "pesoAdicional = '" +cValToChar((cAlias)->DXE_PSBAL) + "',"
			cStatement += "percentualDeRendimento = '" + cValToChar((cDXCAlias)->DXC_PERC) + "',"
			cStatement += "codProduto = '" + cValToChar((cAlias)->DXE_CODPRO) + "'"
			cStatement += " WHERE codConjunto = '" + cValToChar((cAlias)->DXE_CODIGO) + "'"		

		endif
	Endif


	If cTab == "DXL"
		cStatusFardao := "OFF"
		DO case
			case (cAlias)->DXL_STATUS == "1"
			cStatusFardao := "PREVISTO"		
			case (cAlias)->DXL_STATUS == "2"
			cStatusFardao := "EMROMANEIO"		
			case (cAlias)->DXL_STATUS == "3"
			cStatusFardao := "DISPONIVEL"		
			case (cAlias)->DXL_STATUS == "4"
			cStatusFardao := "EMBENEFICIAMENTO"
			case (cAlias)->DXL_STATUS == "5" 	
			cStatusFardao := "BENEFICIADO"
			case (cAlias)->DXL_STATUS == "6" 	
			cStatusFardao := "FINALIZADO"
		EndCase

		If !(AGRFindOff("fardao"," WHERE FARDAO = '" +  cValToChar((cAlias)->DXL_CODIGO)+ "'"	 ))
			cOperacao := "I" 	
			cStatement := "INSERT INTO fardao(codFilial,FARDAO,PERCENTUAL, PESOLIQUIDO, PESOLIQUIDOFARDOS, QTD_FARDOS, STATUSFARDAO, "
			cStatement += "codFazenda,codProduto, codProdutor, codSafra, codVariedade, pesoPrevisto, codLoja ) " 
			cStatement += "VALUES ("
			cStatement += "'" + cValToChar( (cAlias)->DXL_FILIAL) + "',"  //filial		
			cStatement += "'" + cValToChar( (cAlias)->DXL_CODIGO) + "',"  //fardao
			cStatement += "'" + cValToChar( (cAlias)->DXL_RDMTO)  + "',"  //percentual
			cStatement += "'" + cValToChar( (cAlias)->DXL_PSLIQU) + "',"  //peso liquido
			cStatement += "'0',"                                          //qtd fardos -> no inicio ainda não tem fardos beneficiados
			cStatement += "'0',"                                          //Peso liquidos dos fardos -> no inicio ainda não tem fardos beneficiados
			cStatement += "'" + cStatusFardao + "',"  					    //status
			cStatement += "'" + cValToChar((cAlias)->DXL_FAZ)    + "',"    //fazenda
			cStatement += "'" + cValToChar((cAlias)->DXL_CODPRO) + "',"   //produto
			cStatement += "'" + cValToChar((cAlias)->DXL_PRDTOR) + "',"   //produtor
			cStatement += "'" + cValToChar((cAlias)->DXL_SAFRA)  + "',"   //safra		
			cStatement += "'" + cValToChar((cAlias)->DXL_CODVAR) + "',"   //variedade
			cStatement += "'" + cValToChar((cAlias)->DXL_PSESTI) + "',"   //Peso Previsto
			cStatement += "'" + cValToChar((cAlias)->DXL_LJPRO)  + "')"   //loja
		else 
			cOperacao := "U"
			cStatement := "UPDATE fardao SET "
			cStatement +="PERCENTUAL='"+cValToChar( (cAlias)->DXL_RDMTO)+"',"									
			cStatement +="PESOLIQUIDO='"+cValToChar( (cAlias)->DXL_PSLIQU)+"',"
			cStatement +="pesoPrevisto='"+cValToChar( (cAlias)->DXL_PSESTI)+"',"
			cStatement +="STATUSFARDAO='"+cStatusFardao+"' "
			cStatement += "WHERE FARDAO = '" + cValToChar((cAlias)->DXL_CODIGO) + "'"				
			cStatement += " AND STATUSFARDAO in ('PREVISTO','EMROMANEIO')"				
		endif
	Endif

	If cTab == "DX6"
		If !(AGRFindOff("balancadousuario"," WHERE codUsuario= '" +  ALLTRIM(cValToChar((cAlias)->DX6_CODUSU)) + "' and codbalanca = '" + ALLTRIM(cValToChar((cAlias)->DX6_CODBAL))+ "'"	 ))
			If !(AGRFindOff("usuario"," WHERE codUsuario = '" + cValToChar((cAlias)->DX6_CODUSU) + "'"	 ))	
				PswOrder(1)
				if PswSeek((cAlias)->DX6_CODUSU)
					cOperacao := "I" 			
					cStatement := "INSERT INTO usuario (codFilial,codUsuario,login) VALUES ("
					cStatement += "'" + cValToChar((cAlias)->DX6_FILIAL)  + "',"
					cStatement += "'" + cValToChar((cAlias)->DX6_CODUSU) + "',"
					cStatement += "'" + PswRet(1)[1][2] + "')"
					TCSETCONN(_ConnOffline)	
					nSql := TcSqlExec(cStatement)			
					If nSql < 0
							lRetorno := .f.
							MsStatusReport(TcSqlERROR())
					endif		
				endif
			endif
			
			If lRetorno =  .T.
				cOperacao := "I" 		
				cStatement := "INSERT INTO balancadousuario(baudrate,codfilial,codbalanca,databits,descricao,flowcontrolmode,marca,"
				cStatement += "modalidade,modelo,parity,porta,status,stopbits,timeout,codUsuario)"
				cStatement += "VALUES ("
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX5_TIPVEL)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX6_FILIAL)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX6_CODBAL)) + "',"	
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX5_NBITDA)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX5_DESCRI)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX5_CONFLU)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX5_MARCA)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX6_MODAL)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX5_MODELO)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX5_TIPPAR)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX5_TIPPOR)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX5_STATUS)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX5_NBITPA)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX5_TIMOUT)) + "',"
				cStatement += "'" + ALLTRIM(cValToChar((cAlias)->DX6_CODUSU)) + "')"
			endif	
					
		else
			Operacao := "U" 
			cStatement := "UPDATE balancadousuario SET "
			cStatement += "baudrate  = '" 			+ ALLTRIM(cValToChar((cAlias)->DX5_TIPVEL)) + "',"
			cStatement += "databits  = '" 			+ ALLTRIM(cValToChar((cAlias)->DX5_NBITDA)) + "',"
			cStatement += "descricao  = '" 			+ ALLTRIM(cValToChar((cAlias)->DX5_DESCRI)) + "',"
			cStatement += "flowcontrolmode  = '" 	+ ALLTRIM(cValToChar((cAlias)->DX5_CONFLU)) + "',"
			cStatement += "marca  = '" 				+ ALLTRIM(cValToChar((cAlias)->DX5_MARCA)) + "',"
			cStatement += "modalidade  = '" 		+ ALLTRIM(cValToChar((cAlias)->DX6_MODAL)) + "',"
			cStatement += "modelo  = '" 			+ ALLTRIM(cValToChar((cAlias)->DX5_MODELO)) + "',"
			cStatement += "parity  = '" 			+ ALLTRIM(cValToChar((cAlias)->DX5_TIPPAR)) + "',"
			cStatement += "porta  = '" 				+ ALLTRIM(cValToChar((cAlias)->DX5_TIPPOR)) + "',"
			cStatement += "status  = '" 			+ ALLTRIM(cValToChar((cAlias)->DX5_STATUS)) + "',"
			cStatement += "stopbits  = '" 			+ ALLTRIM(cValToChar((cAlias)->DX5_NBITPA)) + "',"
			cStatement += "timeout  = '" 			+ ALLTRIM(cValToChar((cAlias)->DX5_TIMOUT)) + "' "
			cStatement += "where  codUsuario = '"	+ ALLTRIM(cValToChar((cAlias)->DX6_CODUSU)) + "' and codbalanca = '" + ALLTRIM(cValToChar((cAlias)->DX6_CODBAL)) + "'"			
		Endif
	endif 
			
	IF !EMPTY (cStatement)
		TCSETCONN(_ConnOffline)	
		nSql := TcSqlExec(cStatement)			
		If nSql < 0
			lRetorno := .f.
			cMsg	:= TcSqlERROR()
			MsStatusReport(cMsg)
		Endif
	endif
		
	RestArea(aArea)
Return(lRetorno)


/****
**
** Função para o carregamento dos registros da base ONLINE
**
****/
Static Function AGRRecNOSB1LoadBaseOn(cTab,cProduto)
	Local cQry		  := ""
	Local cAliasQry := ""

	cAliasQry:= GetNextAlias( )
	If Select(cAliasQry) > 0
		(cAliasQry)->(dbCloseArea())
	EndIf
	//Seleciona os registros que ainda não foram sincronizados
	cQry := "SELECT B1_FILIAL, B1_COD, B1_DESC FROM "
	cQry += RetSqlName(cTab) +" "+ cTab
	cQry += " WHERE B1_FILIAL = '"+xFilial(cTab)+"'"
	cQry += " AND B1_COD = '" +ALLTRIM(cProduto)+"'"
	cQry += " AND D_E_L_E_T_ = ' ' "
	cQry := ChangeQuery( cQry )

	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )
	DbGoTop()

Return(cAliasQry)

/****
**
** Função para o carregamento dos registros da tabela DXL da base ONLINE
**
****/
Static Function AGRDXCLoadBaseOn(cTab,cCodigo)
	Local cQry		  := ""
	Local cAliasQry := ""

	cAliasQry:= GetNextAlias( )
	If Select(cAliasQry) > 0
		(cAliasQry)->(dbCloseArea())
	EndIf
	//Seleciona os registros que ainda não foram sincronizados
	cQry := "SELECT (R_E_C_N_O_) RECNO, " + cTab + ".* FROM "
	cQry += RetSqlName(cTab) +" "+ cTab
	cQry += " WHERE " + cTab + "_FILIAL = '"+xFilial(cTab)+"'"
	cQry += " AND D_E_L_E_T_ =  ' ' "
	cQry += " AND DXC_CODIGO = '"+cCodigo+"'"
	cQry += " AND DXC_PLUMA = '1'"

	cQry := ChangeQuery( cQry )

	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )
	DbGoTop()

Return(cAliasQry)

/****
**
** Função para o carregamento dos registros da tabela DXF da base ONLINE
**
****/
Static Function AGRDXFLoadBaseOn(cTab,cCodigo)
	Local cQry		  := ""
	Local cAliasQry := ""

	cAliasQry:= GetNextAlias( )
	If Select(cAliasQry) > 0
		(cAliasQry)->(dbCloseArea())
	EndIf
	//Seleciona os registros que ainda não foram sincronizados
	cQry := "SELECT (R_E_C_N_O_) RECNO, " + cTab + ".* FROM "
	cQry += RetSqlName(cTab) +" "+ cTab
	cQry += " WHERE " + cTab + "_FILIAL = '"+xFilial(cTab)+"'"
	cQry += " AND D_E_L_E_T_ = ' ' "
	cQry += " AND DXF_CODIGO = '"+cCodigo+"'"		
	cQry := ChangeQuery( cQry )	
	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )
	DbGoTop()

Return(cAliasQry)

Static Function AGRFindOff(cTab,cwhere)
	Local cQry		  := ""
	Local cAliasQry := ""
	Local lFind	  := .F.
	TCSETCONN(_ConnOffline)	
	cAliasQry:= GetNextAlias( )
	If Select(cAliasQry) > 0
		(cAliasQry)->(dbCloseArea())
	EndIf
	
	cQry := " Select * from "+cTab+" "+cwhere
	cQry := ChangeQuery( cQry )
	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )
	DbGoTop()

	if (cAliasQry)->(!Eof())
		lFind := .T.
	else 
		lFind := .F.
	endif		
	(cAliasQry)->(DbCloseArea())

Return(lFind)


/*/{Protheus.doc} MsStatusReport
Armazena as mensagens do sincronismo.
@author maicol.lange
@since 27/08/2015
@version 1
@param cMsg, Mensagem  a ser armazenada com log e posteriormente ser  mostrada pelo função PtStatusReport
@type function
/*/
static function MsStatusReport(cMsg)
	cID 	:= SUBSTR(cBDOff, AT("/", cBDOff)+1,Len(cBDOff))
	cDate := Substr(DtoC(Date()),4,2) + '/' + Substr(DtoC(Date()),1,2) + '/' + Substr(DtoC(Date()),7,2)
	aadd(aMsReport, '[' + cDate + ' ' + Left(Time(),5) + '] ' + PadR(Left(AllTrim(cID),25),25) + ' ' + cMsg)
return()


/*/{Protheus.doc} PtStatusReport
Mostra as  mensagens de log  do sincronismo no console
@author maicol.lange
@since 27/08/2015
@version 1
/*/
static function PtStatusReport()
	local nX := 0
	For nX := 1 to Len(aMsReport)
		ConOut( aMsReport[nx]  )
		if !isblind()
			AutoGrLog( aMsReport[nx])
		endif	
	Next nX
	
  if !isblind()
  	MostraErro(,"syncUba.log")
  endif 	
return()


/*/{Protheus.doc} AjustaSX1
Cria Perguntas
@author joaquim.burjack
@since 27/08/2015
@version 1
@type function
/*/
Static Function AjustaSX1() 
	//(< cGrupo>, < cOrdem>, < cPergunt>      ,		 < cPergSpa>	  , 			< cPergEng>       , 		< cVar>, < cTipo>, < nTamanho>, [ nDecimal], [ nPreSel], < cGSC>, [ cValid], [ cF3]    ,[ cGrpSXG], [ cPyme], < cVar01>, [ cDef01], [ cDefSpa1], [ cDefEng1], [ cCnt01], [ cDef02], [ cDefSpa2], [ cDefEng2], [ cDef03], [ cDefSpa3], [ cDefEng3], [ cDef04], [ cDefSpa4], [ cDefEng4], [ cDef05], [ cDefSpa5], [ cDefEng5], [ aHelpPor]				      ,					 [ aHelpEng], [ aHelpSpa], [ cHelp])
	PutSx1("AGRA780","01"      ,"Banco Online?"				,"Banco Online"				,"Banco Online"				,"mv_ch1","C"      ,99           ,0           ,0          ,"G"     ,""        ,"" 		,""        ,""       ,"mv_par01",     ""        ,""          ,""        ,""        ,""          ,""          ,""        ,""          ,""          ,""          ,""        ,""          ,""          ,""        ,""      ,""    ,{"Banco de Dados Protheus Online." 					}, ""       ,""      ,		  )
	PutSx1("AGRA780","02"      ,"Ip BD Online?" 			,"Ip BD Online"				,"Ip BD Online"				,"mv_ch2","C"      ,99           ,0           ,0          ,"G"     ,""        ,"" 		,""        ,""       ,"mv_par02",     ""        ,""          ,""        ,""        ,""          ,""          ,""        ,""          ,""          ,""          ,""        ,""          ,""          ,""        ,""      ,""    ,{"Endereço IP do Banco de Dados Protheus Online."	}, ""       ,""      ,		  )
	PutSx1("AGRA780","03"      ,"Banco Offline?"			,"Banco Offline"			,"Banco Offline"			,"mv_ch3","C"      ,99           ,0           ,0          ,"G"     ,""        ,"" 		,""        ,""       ,"mv_par03",     ""        ,""          ,""        ,""        ,""          ,""          ,""        ,""          ,""          ,""          ,""        ,""          ,""          ,""        ,""      ,""    ,{"Banco de Dados UBA Offline." 						}, ""       ,""      ,		  )
	PutSx1("AGRA780","04"      ,"Ip BD Offline?"			,"Ip BD Offline"			,"Ip BD Offline"			,"mv_ch4","C"      ,99           ,0           ,0          ,"G"     ,""        ,"" 		,""        ,""       ,"mv_par04",     ""        ,""          ,""        ,""        ,""          ,""          ,""        ,""          ,""          ,""          ,""        ,""          ,""          ,""        ,""      ,""    ,{"Endereço IP doBanco de Dados UBA Offline." 		}, ""       ,""      ,		  )
	PutSx1("AGRA780","05"      ,"Unidade Beneficiamento"  	,"Unidade Beneficiamento"	,"Unidade Beneficiamento"   ,"mv_ch5","C"      ,99           ,0           ,0          ,"G"     ,""        ,"DX3"	,""        ,""       ,"mv_par05",     ""        ,""          ,""        ,""        ,""          ,""          ,""        ,""          ,""          ,""          ,""        ,""          ,""          ,""        ,""      ,""    ,{"Unidade de Beneficiamento." 		 				}, ""       ,""      ,		  )
Return .T.




/*/{Protheus.doc} VlFardao
Verifica se fardão já foi beneficiado no protheus, caso foi  é deletado os dados no offline
@author maicol.lange
@since 27/08/2015
@version  1
@param cAlias,  Alias do arquivo temporario com os dados do offline
@param cTab, Tabela a ser verificada
@type function
/*/
Static Function VlFardao(cAlias,cTab)
Local 	lretorno	:= .T.
Local 	cQry		:= ""
Local 	aChaveOff   := {"codFilial","FARDAO","codSafra","codProdutor","codLoja","codFazenda"}
Local	nY			:= 0
Local	cSeek 		:= ""
Local	TrbFardao	:= "TrbFardao"
Local	lDelete		:= .F.

	TCSETCONN(_ConnOffline)	

	if (cTab = "DXI")
		If Select(TrbFardao) > 0
			("TrbFardao")->(dbCloseArea())
		EndIf
				
		cQry := "SELECT CODFILIAL, FARDAO,PERCENTUAL,STATUSFARDAO,CODFAZENDA,CODPRODUTO,CODLOJA,CODPRODUTOR,CODSAFRA, "
		cQry +=	" CODVARIEDADE,CONJUNTO_COD AS CONJUNTO,PESOLIQUIDO AS PESO FROM FARDAO  WHERE FARDAO = '" + Alltrim((cAlias)->FARDAO)+"' "
		
		cQry := ChangeQuery( cQry )
		dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), TrbFardao, .F., .T. )
		DbGoTop()
		if (TrbFardao)->(!Eof())
			lretorno := .T.
		else
			lretorno := .F.
		endif
	else 
		TrbFardao	:=  cAlias
	endif

	If lretorno 
		TCSETCONN(_ConnProtheus)
	
		dbselectarea("DXL")
		dbSetOrder(1)
	
		cChave := DXL->(IndexKey())
		aChave := StrTokArr(cChave,"+")
	
		For nY := 1 To (Len(aChave))
			cSeek += PadR( (TrbFardao)->&(aChaveOff[nY]),TamSx3((aChave[nY]))[1])
		Next nY
	
		If DbSeek(cSeek)
			DO case
			case AllTrim((TrbFardao)->STATUSFARDAO) == "PREVISTO"
			cStatusFardao := "1"		
			case AllTrim((TrbFardao)->STATUSFARDAO) == "EMROMANEIO"
			cStatusFardao := "2"		
			case AllTrim((TrbFardao)->STATUSFARDAO) == "DISPONIVEL"
			cStatusFardao := "3"		
			case AllTrim((TrbFardao)->STATUSFARDAO) == "EMBENEFICIAMENTO"
			cStatusFardao := "4"
			case AllTrim((TrbFardao)->STATUSFARDAO) == "BENEFICIADO" 	
			cStatusFardao := "5"
			case AllTrim((TrbFardao)->STATUSFARDAO) == "FINALIZADO" 	
			cStatusFardao := "6"
			EndCase
	
			if DXL->DXL_STATUS > cStatusFardao
				MsStatusReport("Fardao com status maior no protheus: "+(TrbFardao)->FARDAO)
				lDelete  := .T.	
				lretorno := .F.			
			elseif Empty((TrbFardao)->STATUSFARDAO)
				MsStatusReport("Fardao sem status: "+(TrbFardao)->FARDAO)
				lDelete := .T.
				lretorno := .F.	
			elseif AllTrim((TrbFardao)->STATUSFARDAO) == "DISPONIVEL"
				lDelete := .F.	
				lretorno := .F.	
			elseif Empty((TrbFardao)->CONJUNTO) .and. AllTrim((TrbFardao)->STATUSFARDAO) <> "DISPONIVEL"
				MsStatusReport("Fardao sem conjunto: "+(TrbFardao)->FARDAO)
				lDelete := .T.
				lretorno := .F.	
			endif
		else
			MsStatusReport("Fardao não existe no protheus : "+(TrbFardao)->FARDAO)
			lretorno := .F.
		endif
	
		TCSETCONN(_ConnOffline)	
	
		if lDelete
			// deleta fardos
			cQry := "DELETE   FROM 	FARDO WHERE  codFILIAL = '"+xFilial("DXI")+"' AND FARDAO_FARDAO = '"+  ALLTRIM((cAlias)->FARDAO)+"'"
			cQry += " AND	CODSAFRA = '"+ ALLTRIM((cAlias)->codSafra)+"'"
			TcSqlExec(cQry)
	
			// deleta fardao
			cQry := "DELETE   FROM 	FARDAO WHERE  codFILIAL = '"+xFilial("DXL")+"' AND FARDAO = '"+ ALLTRIM((cAlias)->FARDAO)+"'"
			cQry += " AND	codSafra = '"+ ALLTRIM((cAlias)->codSafra)+"'"
			cQry += " AND	codProdutor = '"+ ALLTRIM((cAlias)->codProdutor)+"'"
			cQry += " AND	codLoja = '"+ ALLTRIM((cAlias)->codLoja)+" '"
			cQry += " AND	codFazenda = '"+ ALLTRIM((cAlias)->codFazenda)+"'"
			TcSqlExec(cQry)
		endif	
		
	endif
	
	Iif(cTab = "DXI", (TrbFardao)->(dbCloseArea()),)
return(lretorno)