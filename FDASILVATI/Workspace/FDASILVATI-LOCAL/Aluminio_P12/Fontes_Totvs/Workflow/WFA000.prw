#INCLUDE "WFA000.ch"
#include "SIGAWF.CH"

#DEFINE MV_WFMLBOX	1
#DEFINE MV_WFADMIN	2
#DEFINE MV_WFIMAGE	3
#DEFINE MV_WFHTML		4
#DEFINE MV_WFJAVAS	5
#DEFINE MV_WFSNDAU	6
#DEFINE MV_WFREACT	7
#DEFINE MV_WFMAXJB	8
#DEFINE MV_WFTRANS	9
#DEFINE MV_WFBROWS	10  
#DEFINE MV_WFBRWSR	11
#DEFINE MV_WFDHTTP	12 
#DEFINE MV_WFMSGNR	13
#DEFINE MV_WFNF001	14
#DEFINE MV_WFNF002	15
#DEFINE MV_WFNF003	16
#DEFINE MV_WFMESSE	17
#DEFINE MV_WFNEWJB	18
#DEFINE MV_WFFILA		19
#DEFINE MV_WFENVIO	20   
#DEFINE MV_WFNF004	21
#DEFINE MV_WFREPRO   22

/******************************************************************************
	WFA000
	Janela de cadastro de Parametros do Workflow
******************************************************************************/

function WFA000()
	Local oDlg
	Local nFolder := 1
	Local cCaption := STR0032 //"Parametros do Workflow"
	Local aFolders, aFields   
	Local nTopAdjust :=0
	Local lUpdWF002:= ( SX2->(dbSeek("WFQ")) )     
	Local oRadio
	local nRadio
	
	aFields := {}
	AAdd( aFields, { "MV_WFMLBOX", Space( 20 ),, WFMBoxList() } )	// Caixa de correio do workflow
	AAdd( aFields, { "MV_WFADMIN", Space( 50 ), } )	// E-mail do(s) administrador(es)
	AAdd( aFields, { "MV_WFIMAGE", .f., } )	// Enviar figuras do html como anexo
	AAdd( aFields, { "MV_WFHTML ", .t., } )	// Enviar html no corpo da mensagem
	AAdd( aFields, { "MV_WFJAVAS", .f., } )	// Usa javascript
	AAdd( aFields, { "MV_WFSNDAU", .t., } )	// Envio automatico de mensagens
	AAdd( aFields, { "MV_WFREACT", .f., } )	// Reativar processos automaticamente
	AAdd( aFields, { "MV_WFMAXJB", 5, } )		// Numero max de execucao de retornos por vez
	AAdd( aFields, { "MV_WFTRANS", .f., } )	// Usa transacao
	AAdd( aFields, { "MV_WFBROWS", space( 100 ), } )	// Browser internet utilizado.
	AAdd( aFields, { "MV_WFBRWSR", space( 50 ), } )	// Browser internet utilizado.
	AAdd( aFields, { "MV_WFDHTTP", space( 100 ), } )	// Diretorio HTTP 
	AAdd( aFields, { "MV_WFMSGNR", .f., } )	// Mensagens Nao Reconhecidas
	AAdd( aFields, { "MV_WFNF001", .t., } )	// Notificar se houver erro ao executar funcoes de retorno e timeout
	AAdd( aFields, { "MV_WFNF002", .t., } )	// Notificar ao reativar processos pendentes
	AAdd( aFields, { "MV_WFNF003", .t., } )	// Notificar ao receber mensagens nao reconhecidas. 
	AAdd( aFields, { "MV_WFMESSE", .f., } )	// Habilitar messenger
	AAdd( aFields, { "MV_WFNEWJB", .f., } )	// Habilitar o novo recurso de execucao de jobs no retorno.
	AAdd( aFields, { "MV_WFFILA" , .f., } )	// Habilitar o novo recurso de utilização de filas de envio de email
	AAdd( aFields, { "MV_WFENVIO", 1, } )		// Forma de Envio de Email Em Lote (1) ou Individual (2)
	AAdd( aFields, { "MV_WFNF004", .t., } )	// Notificar se ocorrer erro no envio de mensagens.	
	AAdd( aFields, { "MV_WFREPRO", .F., } )	// Reprocessar wfm's da pasta error.

	aFields := WFAGetMV( aFields )

   aFolders := {}
	AAdd( aFolders, STR0033 ) //"Correio"
	AAdd( aFolders, STR0034 ) //"Processos"
	AAdd( aFolders, STR0035 ) //"Notificacao"
	AAdd( aFolders, STR0036 ) //"Messenger"

	DEFINE MSDIALOG oDlg FROM 92,69 TO 450,575 TITLE cCaption PIXEL
	DEFINE FONT oFont NAME "Arial" SIZE 0, -14 BOLD

    If ( GetRPORelease( "R5" ) ) //Ajusto os componentes na tela para a versão 11.5
        nTopAdjust := -10
    EndIf

    oFolder := TFolder():New( 15 + nTopAdjust, 05, aFolders, aFolders, oDlg, nFolder,,,.T., .T., 240, 150 )

	@  05, 10 GROUP oGroup TO 40,230 LABEL STR0037 PIXEL OF oFolder:aDialogs[ nFolder ] //" Caixa de Correio: "
	@  22, 15 SAY STR0002 COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ] //"Conta:"
	@  22, 55 COMBOBOX aFields[ MV_WFMLBOX,3 ] VAR aFields[ MV_WFMLBOX,2 ] ITEMS aFields[ MV_WFMLBOX,4 ] PIXEL SIZE 75, 10 OF oFolder:aDialogs[ nFolder ]
	
    @  43, 10 GROUP oGroup TO 62,230 LABEL STR0064 PIXEL OF oFolder:aDialogs[ nFolder ] //"Filas de Envio de Email"
	If ( lUpdWF002 )
		@  50, 15 CHECKBOX aFields[ MV_WFFILA,3  ] VAR aFields[ MV_WFFILA,2  ] PROMPT STR0065 PIXEL SIZE 150, 10 OF oFolder:aDialogs[ nFolder ] //"Utilizar filas de envio de email"
    Else
        @  50, 15 SAY STR0066 COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ] //"Para utilizar esta funcionalidade, favor executar o update U_UPDWF002"
    Endif

	@ 65, 10 GROUP oGroup TO 130,230 LABEL STR0038 PIXEL OF oFolder:aDialogs[ nFolder ] //" Composicao da mensagem: "
	@ 78, 15  CHECKBOX aFields[ MV_WFHTML,3  ] VAR aFields[ MV_WFHTML,2  ] PROMPT STR0040 PIXEL SIZE 150, 10 OF oFolder:aDialogs[ nFolder ] //"Envia html no corpo da mensagem."
	@ 91, 15  CHECKBOX aFields[ MV_WFSNDAU,3 ] VAR aFields[ MV_WFSNDAU,2 ] PROMPT STR0041 PIXEL SIZE 150, 10 OF oFolder:aDialogs[ nFolder ] //"Envio automatico."
	@ 104, 15 CHECKBOX aFields[ MV_WFJAVAS,3 ] VAR aFields[ MV_WFJAVAS,2 ] PROMPT STR0042 PIXEL SIZE 150, 10 OF oFolder:aDialogs[ nFolder ] //"Usa Java Script."

   nFolder := 2
	@   5, 10 GROUP oGroup TO 40,230 LABEL STR0043 PIXEL OF oFolder:aDialogs[ nFolder ] //" Execucao de retornos: "
	@  15, 40 SAY STR0044 COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ] //"Execucao(oes) de retorno(s) de processos por vez."
	@  15, 15 MSGET    aFields[ MV_WFMAXJB,3 ] VAR aFields[ MV_WFMAXJB,2 ] PICTURE "9999" PIXEL SIZE 20, 10 OF oFolder:aDialogs[ nFolder ]
	@  29, 15 CHECKBOX aFields[ MV_WFNEWJB,3 ] VAR aFields[ MV_WFNEWJB,2 ] PROMPT STR0060 PIXEL SIZE 200, 10 OF oFolder:aDialogs[ nFolder ] //"Habilitar execucao de retorno de processos por demanda."

	@  45, 10 GROUP oGroup TO 94,230 LABEL STR0045 PIXEL OF oFolder:aDialogs[ nFolder ] //" Tratamento de erros: "
	@  55, 15 CHECKBOX aFields[ MV_WFREACT,3 ] VAR aFields[ MV_WFREACT,2 ] PROMPT STR0046 PIXEL SIZE 200, 10 OF oFolder:aDialogs[ nFolder ] //"Reativar processos automaticamente."
	@  69, 15 CHECKBOX aFields[ MV_WFTRANS,3 ] VAR aFields[ MV_WFTRANS,2 ] PROMPT STR0047 PIXEL SIZE 200, 10 OF oFolder:aDialogs[ nFolder ] //"Usar TRANSACAO na execucao de funcoes 'RETORNO' e 'TIMEOUTs'."
	@  83, 15 CHECKBOX aFields[ MV_WFREPRO,3 ] VAR aFields[ MV_WFREPRO,2 ] PROMPT STR0068 PIXEL SIZE 200, 10 OF oFolder:aDialogs[ nFolder ] //"Reprocessar arquivos da pasta error."

	@  99, 10 GROUP oGroup TO 130,230 LABEL STR0061 PIXEL OF oFolder:aDialogs[ nFolder ] //" Tratamento de erros: "                                                                        	
	@  109, 15 Radio aFields[ MV_WFENVIO,3 ] VAR aFields[ MV_WFENVIO,2] ITEMS STR0062,STR0063 SIZE 200,10 OF oFolder:aDialogs[ nFolder ]   


   nFolder := 3
	@   5, 10 GROUP oGroup TO 60,230 LABEL STR0048 PIXEL OF oFolder:aDialogs[ nFolder ] //" E-mail do administrador: "
	@  28, 15 SAY STR0049 COLOR CLR_BLUE PIXEL OF oFolder:aDialogs[ nFolder ] //"Endereco:"
	@  28, 55 MSGET    aFields[ MV_WFADMIN,3 ] VAR aFields[ MV_WFADMIN,2 ] PIXEL SIZE 170, 10 OF oFolder:aDialogs[ nFolder ]

	@  65, 10 GROUP oGroup TO 130,230 LABEL STR0050 PIXEL OF oFolder:aDialogs[ nFolder ] //" Enviar notificacao: "
	@  78, 15 CHECKBOX aFields[ MV_WFNF001,3 ] VAR aFields[ MV_WFNF001,2 ] PROMPT STR0051 PIXEL SIZE 200, 10 OF oFolder:aDialogs[ nFolder ] //"Ao ocorrer na execução de retorno ou timeout."
	@  91, 15 CHECKBOX aFields[ MV_WFNF002,3 ] VAR aFields[ MV_WFNF002,2 ] PROMPT STR0052 PIXEL SIZE 200, 10 OF oFolder:aDialogs[ nFolder ] //"Ao reativar processos pendentes."
	@ 104, 15 CHECKBOX aFields[ MV_WFNF003,3 ] VAR aFields[ MV_WFNF003,2 ] PROMPT STR0053 PIXEL SIZE 200, 10 OF oFolder:aDialogs[ nFolder ] //"Ao receber mensagens nao reconhecidas."
	@ 117, 15 CHECKBOX aFields[ MV_WFNF004,3 ] VAR aFields[ MV_WFNF004,2 ] PROMPT STR0067 PIXEL SIZE 200, 10 OF oFolder:aDialogs[ nFolder ] //"Ao ocorrer falha no envio de email."

   nFolder := 4
	@   5, 10 GROUP oGroup TO 60,230 LABEL STR0054 PIXEL OF oFolder:aDialogs[ nFolder ] //" Browser Internet: "
	@  23, 15 SAY STR0055 PIXEL OF oFolder:aDialogs[ nFolder ] //"Caminho:"
	@  23, 55 MSGET	 aFields[ MV_WFBROWS,3 ] VAR aFields[ MV_WFBROWS,2 ] PIXEL SIZE 170, 10 OF oFolder:aDialogs[ nFolder ]
	@  36, 15 SAY STR0056 PIXEL OF oFolder:aDialogs[ nFolder ] //"Servidor:"
	@  36, 55 MSGET	 aFields[ MV_WFBRWSR,3 ] VAR aFields[ MV_WFBRWSR,2 ] PIXEL SIZE 110, 10 OF oFolder:aDialogs[ nFolder ]

	@  65, 10 GROUP oGroup TO 120,230 LABEL STR0057 PIXEL OF oFolder:aDialogs[ nFolder ] //" Diretorio HTTP: "
	@  91, 15 SAY STR0058 PIXEL OF oFolder:aDialogs[ nFolder ] //"Caminho: "
	@  91, 55 MSGET	 aFields[ MV_WFDHTTP,3 ] VAR aFields[ MV_WFDHTTP,2 ] PIXEL SIZE 170, 10 OF oFolder:aDialogs[ nFolder ]
	@ 122, 10 CHECKBOX aFields[ MV_WFMESSE,3 ] VAR aFields[ MV_WFMESSE,2 ] PROMPT STR0059 PIXEL SIZE 200, 10 OF oFolder:aDialogs[ nFolder ] //"Habilitar messenger automaticamente. (proximo logon)"

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar( oDlg, {|| WFASetMV( aFields ), oDlg:End() }, {|| oDlg:End() } )
return