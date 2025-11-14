#INCLUDE "PROTHEUS.CH"  

User Function Sx3bWmsNew(aSx3)
//
// --- ATENÇÃO ---
// Coloque .F. na 2a. posição de cada elemento do array, para os dados do SX3
// que não serão atualizados quando o campo já existir.
//
//
// Campos Tabela D00
//
aAdd( aSX3, { ;
	{ 'D00', .T. }, ; //X3_ARQUIVO
	{ '19', .T. }, ; //X3_ORDEM
	{ 'D00_CODVOL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cod Volume', .T. }, ; //X3_TITULO
	{ 'Cod Volumen', .T. }, ; //X3_TITSPA
	{ 'Volume Code', .T. }, ; //X3_TITENG
	{ 'Código do Volume', .T. }, ; //X3_DESCRIC
	{ 'Codigo del Volumen', .T. }, ; //X3_DESCSPA
	{ 'Volume Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D00', .T. }, ; //X3_ARQUIVO
	{ '09', .T. }, ; //X3_ORDEM
	{ 'D00_DTENDF', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Dt.End.Fim', .T. }, ; //X3_TITULO
	{ 'Fch DirecFin', .T. }, ; //X3_TITSPA
	{ 'End Ship Dt', .T. }, ; //X3_TITENG
	{ 'Data Enderec. Final', .T. }, ; //X3_DESCRIC
	{ 'Fecha Dirección Final', .T. }, ; //X3_DESCSPA
	{ 'End Shipment Date', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D00', .T. }, ; //X3_ARQUIVO
	{ '10', .T. }, ; //X3_ORDEM
	{ 'D00_HRENDF', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Hora End.Fim', .T. }, ; //X3_TITULO
	{ 'Hora Dir.Fin', .T. }, ; //X3_TITSPA
	{ 'End Ship Tm', .T. }, ; //X3_TITENG
	{ 'Hora End.Fim', .T. }, ; //X3_DESCRIC
	{ 'Hora Direccion Fin', .T. }, ; //X3_DESCSPA
	{ 'End Shipment Time', .T. }, ; //X3_DESCENG
	{ '99:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D00', .T. }, ; //X3_ARQUIVO
	{ '14', .T. }, ; //X3_ORDEM
	{ 'D00_DTDOCF', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Dt.Trans.F', .T. }, ; //X3_TITULO
	{ 'FchTrans F.', .T. }, ; //X3_TITSPA
	{ 'End Trans Dt', .T. }, ; //X3_TITENG
	{ 'Data Transfer.Final', .T. }, ; //X3_DESCRIC
	{ 'Fecha Transf Final', .T. }, ; //X3_DESCSPA
	{ 'End Transf Date', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D00', .T. }, ; //X3_ARQUIVO
	{ '15', .T. }, ; //X3_ORDEM
	{ 'D00_HRDOCF', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Hora Trans.F', .T. }, ; //X3_TITULO
	{ 'Hora Trans.F', .T. }, ; //X3_TITSPA
	{ 'End Tran Tm', .T. }, ; //X3_TITENG
	{ 'Hora Trans.Fim', .T. }, ; //X3_DESCRIC
	{ 'Hora Trans.Fin', .T. }, ; //X3_DESCSPA
	{ 'End Transfer Time', .T. }, ; //X3_DESCENG
	{ '99:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D00', .T. }, ; //X3_ARQUIVO
	{ '18', .T. }, ; //X3_ORDEM
	{ 'D00_DTEMBF', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Dt.Emb.Fim', .T. }, ; //X3_TITULO
	{ 'Fch Emb. Fin', .T. }, ; //X3_TITSPA
	{ 'End Ship Dt', .T. }, ; //X3_TITENG
	{ 'Data Embarque Final', .T. }, ; //X3_DESCRIC
	{ 'Fecha Embarque final', .T. }, ; //X3_DESCSPA
	{ 'End Shipment Date', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D00', .T. }, ; //X3_ARQUIVO
	{ '19', .T. }, ; //X3_ORDEM
	{ 'D00_HREMBF', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Hora Emb.Fim', .T. }, ; //X3_TITULO
	{ 'Hora Emb.Fin', .T. }, ; //X3_TITSPA
	{ 'End Ship Tm', .T. }, ; //X3_TITENG
	{ 'Hora Embarque Fim', .T. }, ; //X3_DESCRIC
	{ 'Hora Embarque Fin', .T. }, ; //X3_DESCSPA
	{ 'End Shipment Date', .T. }, ; //X3_DESCENG
	{ '99:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D00', .T. }, ; //X3_ARQUIVO
	{ '18', .T. }, ; //X3_ORDEM
	{ 'D00_TIPEMB', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Tipo Emb.', .T. }, ; //X3_TITULO
	{ 'Tipo Emb.', .T. }, ; //X3_TITSPA
	{ 'Shipm. Type', .T. }, ; //X3_TITENG
	{ 'Tipo de Embarque', .T. }, ; //X3_DESCRIC
	{ 'Tipo de Embarque', .T. }, ; //X3_DESCSPA
	{ 'Shipment Type', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D00', .T. }, ; //X3_ARQUIVO
	{ '26', .T. }, ; //X3_ORDEM
	{ 'D00_TPEND', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 9	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Tempo Ender.', .T. }, ; //X3_TITULO
	{ 'Tiempo Direc', .T. }, ; //X3_TITSPA
	{ 'Address Time', .T. }, ; //X3_TITENG
	{ 'Tempo Endereçamento', .T. }, ; //X3_DESCRIC
	{ 'TIempo Direccion', .T. }, ; //X3_DESCSPA
	{ 'Address Time', .T. }, ; //X3_DESCENG
	{ '999:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'CalcTmpMov(D00->D00_DATEND, D00->D00_DTENDF, D00->D00_HOREND, D00->D00_HRENDF,3)', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'CalcTmpMov(D00->D00_DATEND, D00->D00_DTENDF, D00->D00_HOREND, D00->D00_HRENDF,3)', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D00', .T. }, ; //X3_ARQUIVO
	{ '27', .T. }, ; //X3_ORDEM
	{ 'D00_TPDOC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 9	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Tempo Transf', .T. }, ; //X3_TITULO
	{ 'Tiemp Transf', .T. }, ; //X3_TITSPA
	{ 'Transf Time', .T. }, ; //X3_TITENG
	{ 'Tempo Tranferência', .T. }, ; //X3_DESCRIC
	{ 'Tiempo Transferencia', .T. }, ; //X3_DESCSPA
	{ 'Transfer Time', .T. }, ; //X3_DESCENG
	{ '999:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'CalcTmpMov(D00->D00_DATDOC, D00->D00_DTDOCF, D00->D00_HORDOC, D00->D00_HRDOCF,3)', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'CalcTmpMov(D00->D00_DATDOC, D00->D00_DTDOCF, D00->D00_HORDOC, D00->D00_HRDOCF,3)', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D00', .T. }, ; //X3_ARQUIVO
	{ '28', .T. }, ; //X3_ORDEM
	{ 'D00_TPEMB', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 9	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Tempo Embarq', .T. }, ; //X3_TITULO
	{ 'Tiemp Embarq', .T. }, ; //X3_TITSPA
	{ 'Ship Time', .T. }, ; //X3_TITENG
	{ 'Tempo Embarque', .T. }, ; //X3_DESCRIC
	{ 'Tiempo Embarque', .T. }, ; //X3_DESCSPA
	{ 'Shipment Time', .T. }, ; //X3_DESCENG
	{ '999:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'CalcTmpMov(D00->D00_DATEMB, D00->D00_DTEMBF, D00->D00_HOREMB, D00->D00_HREMBF,3)', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'CalcTmpMov(D00->D00_DATEMB, D00->D00_DTEMBF, D00->D00_HOREMB, D00->D00_HREMBF,3)', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D00', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'D00_HOREND', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Hr. Enderec.', .T. }, ; //X3_TITULO
	{ 'Hr. Direcc.', .T. }, ; //X3_TITSPA
	{ 'Addr. Time', .T. }, ; //X3_TITENG
	{ 'Hora do Endereçamento', .T. }, ; //X3_DESCRIC
	{ 'Hora del Direccionam.', .T. }, ; //X3_DESCSPA
	{ 'Addressing Time', .T. }, ; //X3_DESCENG
	{ '99:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D00', .T. }, ; //X3_ARQUIVO
	{ '13', .T. }, ; //X3_ORDEM
	{ 'D00_HORDOC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Hr. Transf.', .T. }, ; //X3_TITULO
	{ 'Hr. Transf.', .T. }, ; //X3_TITSPA
	{ 'Transf. Time', .T. }, ; //X3_TITENG
	{ 'Hora da Transferência', .T. }, ; //X3_DESCRIC
	{ 'Hora de Transferencia', .T. }, ; //X3_DESCSPA
	{ 'Transfer Time', .T. }, ; //X3_DESCENG
	{ '99:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D00', .T. }, ; //X3_ARQUIVO
	{ '17', .T. }, ; //X3_ORDEM
	{ 'D00_HOREMB', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Hr. Embarque', .T. }, ; //X3_TITULO
	{ 'Hr. Embarque', .T. }, ; //X3_TITSPA
	{ 'Shipm. Time', .T. }, ; //X3_TITENG
	{ 'Hora do Embarque', .T. }, ; //X3_DESCRIC
	{ 'Hora del Embarque', .T. }, ; //X3_DESCSPA
	{ 'Shipment Time', .T. }, ; //X3_DESCENG
	{ '99:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela DCV
//
aAdd( aSX3, { ;
	{ 'DCV', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'DCV_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial do Sistema', .T. }, ; //X3_DESCRIC
	{ 'Sucursal del Sistema', .T. }, ; //X3_DESCSPA
	{ 'System Branch', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCV', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'DCV_CODMNT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cod Montagem', .T. }, ; //X3_TITULO
	{ 'Cod Montaje', .T. }, ; //X3_TITSPA
	{ 'Assemble Cd', .T. }, ; //X3_TITENG
	{ 'Código da montagem', .T. }, ; //X3_DESCRIC
	{ 'Código del montaje', .T. }, ; //X3_DESCSPA
	{ 'Assemble Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCV', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'DCV_CARGA', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Carga', .T. }, ; //X3_TITULO
	{ 'Carga', .T. }, ; //X3_TITSPA
	{ 'Load', .T. }, ; //X3_TITENG
	{ 'Carga', .T. }, ; //X3_DESCRIC
	{ 'Carga', .T. }, ; //X3_DESCSPA
	{ 'Load', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCV', .T. }, ; //X3_ARQUIVO
	{ '04', .T. }, ; //X3_ORDEM
	{ 'DCV_PEDIDO', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Pedido', .T. }, ; //X3_TITULO
	{ 'Pedido', .T. }, ; //X3_TITSPA
	{ 'Order', .T. }, ; //X3_TITENG
	{ 'Pedido de venda', .T. }, ; //X3_DESCRIC
	{ 'Pedido de venta', .T. }, ; //X3_DESCSPA
	{ 'Sales Order', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCV', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'DCV_CODVOL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Volume', .T. }, ; //X3_TITULO
	{ 'Volumen', .T. }, ; //X3_TITSPA
	{ 'Volume', .T. }, ; //X3_TITENG
	{ 'Código do Volume', .T. }, ; //X3_DESCRIC
	{ 'Codigo del Volumen', .T. }, ; //X3_DESCSPA
	{ 'Volume Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(129) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCV', .T. }, ; //X3_ARQUIVO
	{ '06', .T. }, ; //X3_ORDEM
	{ 'DCV_PRDORI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Prd. Origem', .T. }, ; //X3_TITULO
	{ 'Prod. Origen', .T. }, ; //X3_TITSPA
	{ 'Src Prod', .T. }, ; //X3_TITENG
	{ 'Produto Origem', .T. }, ; //X3_DESCRIC
	{ 'Producto origen', .T. }, ; //X3_DESCSPA
	{ 'Source Product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(129) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCV', .T. }, ; //X3_ARQUIVO
	{ '07', .T. }, ; //X3_ORDEM
	{ 'DCV_CODPRO', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cód.Produto', .T. }, ; //X3_TITULO
	{ 'Cod.Producto', .T. }, ; //X3_TITSPA
	{ 'Product Code', .T. }, ; //X3_TITENG
	{ 'Código do Produto', .T. }, ; //X3_DESCRIC
	{ 'Codigo do Producto', .T. }, ; //X3_DESCSPA
	{ 'Product Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(129) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCV', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'DCV_DESCR', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 40, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'Descrição', .T. }, ; //X3_TITULO
	{ 'Descripción', .T. }, ; //X3_TITSPA
	{ 'Description', .T. }, ; //X3_TITENG
	{ 'Descrição do produto', .T. }, ; //X3_DESCRIC
	{ 'Descripción del producto', .T. }, ; //X3_DESCSPA
	{ 'Product Description', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'POSICIONE("SB1",1,XFILIAL("SB1")+DCV->DCV_CODPRO,"B1_DESC")', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'POSICIONE("SB1",1,XFILIAL("SB1")+DCV->DCV_CODPRO,"B1_DESC")', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCV', .T. }, ; //X3_ARQUIVO
	{ '09', .T. }, ; //X3_ORDEM
	{ 'DCV_LOTE', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Lote', .T. }, ; //X3_TITULO
	{ 'Lote', .T. }, ; //X3_TITSPA
	{ 'Lot', .T. }, ; //X3_TITENG
	{ 'Número do Lote', .T. }, ; //X3_DESCRIC
	{ 'Numero de Lote', .T. }, ; //X3_DESCSPA
	{ 'Lot Number', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(129) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '068', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCV', .T. }, ; //X3_ARQUIVO
	{ '10', .T. }, ; //X3_ORDEM
	{ 'DCV_SUBLOT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'SubLote', .T. }, ; //X3_TITULO
	{ 'Sublote', .T. }, ; //X3_TITSPA
	{ 'SubLot', .T. }, ; //X3_TITENG
	{ 'Número do SubLote', .T. }, ; //X3_DESCRIC
	{ 'Numero de Sublote', .T. }, ; //X3_DESCSPA
	{ 'SubLot Number', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(129) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCV', .T. }, ; //X3_ARQUIVO
	{ '11', .T. }, ; //X3_ORDEM
	{ 'DCV_ITEM', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Item', .T. }, ; //X3_TITULO
	{ 'Ítem', .T. }, ; //X3_TITSPA
	{ 'Item', .T. }, ; //X3_TITENG
	{ 'Item Pedido de Venda', .T. }, ; //X3_DESCRIC
	{ 'ítem pedido de venta', .T. }, ; //X3_DESCSPA
	{ 'Sale order item', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(129) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCV', .T. }, ; //X3_ARQUIVO
	{ '12', .T. }, ; //X3_ORDEM
	{ 'DCV_SEQUEN', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Seq.Docto', .T. }, ; //X3_TITULO
	{ 'Sec.Documen', .T. }, ; //X3_TITSPA
	{ 'Doc.Sequence', .T. }, ; //X3_TITENG
	{ 'Sequência do Pedido', .T. }, ; //X3_DESCRIC
	{ 'Secuencia del Pedido', .T. }, ; //X3_DESCSPA
	{ 'Sequence of Order', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(129) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCV', .T. }, ; //X3_ARQUIVO
	{ '13', .T. }, ; //X3_ORDEM
	{ 'DCV_STATUS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Status', .T. }, ; //X3_TITULO
	{ 'Estatus', .T. }, ; //X3_TITSPA
	{ 'Status', .T. }, ; //X3_TITENG
	{ 'Status do Item', .T. }, ; //X3_DESCRIC
	{ 'Estatus del Item', .T. }, ; //X3_DESCSPA
	{ 'Status of Item', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(129) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Não Liberado;2=Liberado', .T. }, ; //X3_CBOX
	{ '1=No Liberado;2=Liberado', .T. }, ; //X3_CBOXSPA
	{ '1=Not Released;2=Released', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCV', .T. }, ; //X3_ARQUIVO
	{ '14', .T. }, ; //X3_ORDEM
	{ 'DCV_DATINI', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Data Início', .T. }, ; //X3_TITULO
	{ 'Fch Inicio', .T. }, ; //X3_TITSPA
	{ 'St Dt', .T. }, ; //X3_TITENG
	{ 'Data início', .T. }, ; //X3_DESCRIC
	{ 'Fecha Inicio', .T. }, ; //X3_DESCSPA
	{ 'Start Date', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCV', .T. }, ; //X3_ARQUIVO
	{ '15', .T. }, ; //X3_ORDEM
	{ 'DCV_HORINI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Hora Início', .T. }, ; //X3_TITULO
	{ 'Hora Inicio', .T. }, ; //X3_TITSPA
	{ 'Start Time', .T. }, ; //X3_TITENG
	{ 'Hora início', .T. }, ; //X3_DESCRIC
	{ 'Hora início', .T. }, ; //X3_DESCSPA
	{ 'Start Time', .T. }, ; //X3_DESCENG
	{ '99:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCV', .T. }, ; //X3_ARQUIVO
	{ '16', .T. }, ; //X3_ORDEM
	{ 'DCV_DATFIM', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Data Fim', .T. }, ; //X3_TITULO
	{ 'Fch Fin', .T. }, ; //X3_TITSPA
	{ 'End Dt', .T. }, ; //X3_TITENG
	{ 'Data fim', .T. }, ; //X3_DESCRIC
	{ 'Data fin', .T. }, ; //X3_DESCSPA
	{ 'End Date', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCV', .T. }, ; //X3_ARQUIVO
	{ '17', .T. }, ; //X3_ORDEM
	{ 'DCV_HORFIM', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Hora Fim', .T. }, ; //X3_TITULO
	{ 'Hora Fin', .T. }, ; //X3_TITSPA
	{ 'End Time', .T. }, ; //X3_TITENG
	{ 'Hora fim', .T. }, ; //X3_DESCRIC
	{ 'Hora Fin', .T. }, ; //X3_DESCSPA
	{ 'End Time', .T. }, ; //X3_DESCENG
	{ '99:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCV', .T. }, ; //X3_ARQUIVO
	{ '18', .T. }, ; //X3_ORDEM
	{ 'DCV_TMPMNT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 9	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Tempo Movto', .T. }, ; //X3_TITULO
	{ 'Tiempo Movto', .T. }, ; //X3_TITSPA
	{ 'Move Time', .T. }, ; //X3_TITENG
	{ 'Tempo movimento', .T. }, ; //X3_DESCRIC
	{ 'Tiempo movimiento', .T. }, ; //X3_DESCSPA
	{ 'Movement Time', .T. }, ; //X3_DESCENG
	{ '999:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'CalcTmpMov(DCV->DCV_DATINI, DCV->DCV_DATFIM, DCV->DCV_HORINI, DCV->DCV_HORFIM,3)', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'CalcTmpMov(DCV->DCV_DATINI, DCV->DCV_DATFIM, DCV->DCV_HORINI, DCV->DCV_HORFIM,3)', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCV', .T. }, ; //X3_ARQUIVO
	{ '19', .T. }, ; //X3_ORDEM
	{ 'DCV_CODOPE', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Operador', .T. }, ; //X3_TITULO
	{ 'Operador', .T. }, ; //X3_TITSPA
	{ 'Operator', .T. }, ; //X3_TITENG
	{ 'Operador', .T. }, ; //X3_DESCRIC
	{ 'Operador', .T. }, ; //X3_DESCSPA
	{ 'Operator', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCV', .T. }, ; //X3_ARQUIVO
	{ '20', .T. }, ; //X3_ORDEM
	{ 'DCV_NOMOPE', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 30, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Nome Opera.', .T. }, ; //X3_TITULO
	{ 'Nome Opera.', .T. }, ; //X3_TITSPA
	{ 'Oper Name', .T. }, ; //X3_TITENG
	{ 'Nome do Operador', .T. }, ; //X3_DESCRIC
	{ 'Nombre del operador', .T. }, ; //X3_DESCSPA
	{ 'Operator Name', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ "Posicione('DCD' ,1,xFilial('DCD')+DCV->DCV_CODOPE,'DCD_NOMFUN')", .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ "Posicione('DCD' ,1,xFilial('DCD')+DCV->DCV_CODOPE,'DCD_NOMFUN')", .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCV', .T. }, ; //X3_ARQUIVO
	{ '21', .T. }, ; //X3_ORDEM
	{ 'DCV_QUANT', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtd.Produtos', .T. }, ; //X3_TITULO
	{ 'Cant.Prod.', .T. }, ; //X3_TITSPA
	{ 'Amt products', .T. }, ; //X3_TITENG
	{ 'Quantidade de Produtos', .T. }, ; //X3_DESCRIC
	{ 'Cantidad de Productos', .T. }, ; //X3_DESCSPA
	{ 'Amount of Products', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela DCZ
//
aAdd( aSX3, { ;
	{ 'DCZ', .T. }, ; //X3_ARQUIVO
	{ '10', .T. }, ; //X3_ORDEM
	{ 'DCZ_PRDORI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Prd. Origem', .T. }, ; //X3_TITULO
	{ 'Prod. Origen', .T. }, ; //X3_TITSPA
	{ 'Src Prod', .T. }, ; //X3_TITENG
	{ 'Produto Origem', .T. }, ; //X3_DESCRIC
	{ 'Producto origen', .T. }, ; //X3_DESCSPA
	{ 'Source Product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCPO("SB1")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SB1', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela DC3
//
aAdd( aSX3, { ;
	{ 'DC3', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'DC3_REABAS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Serv.Reabast', .T. }, ; //X3_TITULO
	{ 'Serv.Reabast', .T. }, ; //X3_TITSPA
	{ 'Refuel Serv.', .T. }, ; //X3_TITENG
	{ 'Serviço Reabastecimento', .T. }, ; //X3_DESCRIC
	{ 'Servicio Reabastecimiento', .T. }, ; //X3_DESCSPA
	{ 'Refueling Service', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'DC5', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '012', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DC3', .T. }, ; //X3_ARQUIVO
	{ '07', .T. }, ; //X3_ORDEM
	{ 'DC3_TPESTR', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Estr.Fisica', .T. }, ; //X3_TITULO
	{ 'Estr.Fisica', .T. }, ; //X3_TITSPA
	{ 'Phys.Struct.', .T. }, ; //X3_TITENG
	{ 'Cod. da Estrutura Fisica', .T. }, ; //X3_DESCRIC
	{ 'Cod. de Estructura Fisica', .T. }, ; //X3_DESCSPA
	{ 'Physical Structure Code', .T. }, ; //X3_DESCENG
	{ '999999', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'DC8', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ 'S', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .T. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DC3', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'DC3_DESEST', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 30, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Dsc.Est.Fis.', .T. }, ; //X3_TITULO
	{ 'Dsc.Est.Fis.', .T. }, ; //X3_TITSPA
	{ 'Phy.St.Des.', .T. }, ; //X3_TITENG
	{ 'Dsc.Estrutura Física', .T. }, ; //X3_DESCRIC
	{ 'Dsc.Estructura Fisica', .T. }, ; //X3_DESCSPA
	{ 'Phys.Structure Descript.', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'DC8', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'Posicione("DC8",1,xFilial("DC8")+DC3->DC3_TPESTR,"DC8_DESEST")', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DC3', .T. }, ; //X3_ARQUIVO
	{ '10', .T. }, ; //X3_ORDEM
	{ 'DC3_DESNOR', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 30, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Desc. Norma', .T. }, ; //X3_TITULO
	{ 'Desc. Norma', .T. }, ; //X3_TITSPA
	{ 'Norm Descr.', .T. }, ; //X3_TITENG
	{ 'Descrição da Norma', .T. }, ; //X3_DESCRIC
	{ 'Descripcion de la Norma', .T. }, ; //X3_DESCSPA
	{ 'Norm Description', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'Posicione("DC2",1,xFilial("DC2")+DC3->DC3_CODNOR,"DC2_DESNOR")', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DC3', .T. }, ; //X3_ARQUIVO
	{ '12', .T. }, ; //X3_ORDEM
	{ 'DC3_TIPREP', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Tipo Repos.', .T. }, ; //X3_TITULO
	{ 'Tipo Repos.', .T. }, ; //X3_TITSPA
	{ 'Replenish Tp', .T. }, ; //X3_TITENG
	{ 'Tipo Reposição', .T. }, ; //X3_DESCRIC
	{ 'Tipo Reposicion', .T. }, ; //X3_DESCSPA
	{ 'Replenishment Type', .T. }, ; //X3_DESCENG
	{ '9', .T. }, ; //X3_PICTURE
	{ 'Pertence("12")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Norma;2=Completar', .T. }, ; //X3_CBOX
	{ '1=Norma;2=Completar', .T. }, ; //X3_CBOXSPA
	{ '1=Rule;2=Complete', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .T. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DC3', .T. }, ; //X3_ARQUIVO
	{ '13', .T. }, ; //X3_ORDEM
	{ 'DC3_PERREP', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 9	, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Tx. Repos. %', .T. }, ; //X3_TITULO
	{ 'Ts. Repos. %', .T. }, ; //X3_TITSPA
	{ 'Repl. %', .T. }, ; //X3_TITENG
	{ 'Percentual para Reposição', .T. }, ; //X3_DESCRIC
	{ 'Porcentaje para Reposic.', .T. }, ; //X3_DESCSPA
	{ 'Percent. for Replacement', .T. }, ; //X3_DESCENG
	{ '@E 999999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .T. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DC3', .T. }, ; //X3_ARQUIVO
	{ '14', .T. }, ; //X3_ORDEM
	{ 'DC3_PERAPM', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 9	, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ '%Apanhe Max', .T. }, ; //X3_TITULO
	{ '%Recol Max', .T. }, ; //X3_TITSPA
	{ 'Max.Pickup%', .T. }, ; //X3_TITENG
	{ 'Percentual Apanhe  Máximo', .T. }, ; //X3_DESCRIC
	{ 'Porcentaje Recol. Maxima', .T. }, ; //X3_DESCSPA
	{ 'Maximum Pickup Percentage', .T. }, ; //X3_DESCENG
	{ '@E 999999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .T. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DC3', .T. }, ; //X3_ARQUIVO
	{ '19', .T. }, ; //X3_ORDEM
	{ 'DC3_PRIEND', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Prio. Endera', .T. }, ; //X3_TITULO
	{ 'Prior. Ubica', .T. }, ; //X3_TITSPA
	{ 'Address Prio', .T. }, ; //X3_TITENG
	{ 'Prioridade de Endereçamen', .T. }, ; //X3_DESCRIC
	{ 'Prioridad Ubicación', .T. }, ; //X3_DESCSPA
	{ 'Addressing Priority', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ 'Pertence("12")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Picking;2=Pulmão', .T. }, ; //X3_CBOX
	{ '1=Picking;2=Pulmón', .T. }, ; //X3_CBOXSPA
	{ '1=Picking;2=Lung', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DC3', .T. }, ; //X3_ARQUIVO
	{ '20', .T. }, ; //X3_ORDEM
	{ 'DC3_TIPEND', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Tipo Endera', .T. }, ; //X3_TITULO
	{ 'Tp.Ubicacion', .T. }, ; //X3_TITSPA
	{ 'Address Tp', .T. }, ; //X3_TITENG
	{ 'Tipo Endereçamento', .T. }, ; //X3_DESCRIC
	{ 'Tipo de ubicacion', .T. }, ; //X3_DESCSPA
	{ 'Address Type', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ 'Pertence("1234")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"2"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Endereços Vazios;2=Endereços Parc. Cheios;3=Endereços Parc. Cheios Sem Misturar Lotes;4=Compartilha End. Produtos Diferentes', .T. }, ; //X3_CBOX
	{ '1=Direcciones vacias;2=Direcciones Parc. Completas;3=Direcciones Parc. Completas sin mezclar lotes;4=Comparte Direcc. Prod.', .T. }, ; //X3_CBOXSPA
	{ '1=Blank Address;2=Part Full Address;3=Part Full Address without mix batches;4=Share Diff Prod Address', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DC3', .T. }, ; //X3_ARQUIVO
	{ '24', .T. }, ; //X3_ORDEM
	{ 'DC3_UMMOV', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'UM Movimento', .T. }, ; //X3_TITULO
	{ 'UM Movimient', .T. }, ; //X3_TITSPA
	{ 'UM Mov', .T. }, ; //X3_TITENG
	{ 'Unidade Medida Movto', .T. }, ; //X3_DESCRIC
	{ 'Unidad Medida Movto', .T. }, ; //X3_DESCSPA
	{ 'Movement Measure Unit', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("123")'		, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"1"	', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Primeira Unidade Medida;2=Segunda Unidade Medida;3=Solicita Unidade Medida', .T. }, ; //X3_CBOX
	{ '1=Primera unidad medida;2=Segunda unidad medida;3=Solicita unidad medida', .T. }, ; //X3_CBOXSPA
	{ '1=First Measure Unit;2=Second Measure Unit;3=Request Measure Unit', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '"1"', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela DC8
//
aAdd( aSX3, { ;
	{ 'DC8', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'DC8_LOCPAD', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Arm. Padrão', .T. }, ; //X3_TITULO
	{ 'Deposit.Esta', .T. }, ; //X3_TITSPA
	{ 'Std. Warehs.', .T. }, ; //X3_TITENG
	{ 'Armazem Padrão', .T. }, ; //X3_DESCRIC
	{ 'Deposito Estandar', .T. }, ; //X3_DESCSPA
	{ 'Standard Warehouse', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCpo("NNR")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'NNR', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela D0A
//
aAdd( aSX3, { ;
	{ 'D0A', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'D0A_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial do Sistema', .T. }, ; //X3_DESCRIC
	{ 'Sucursal', .T. }, ; //X3_DESCSPA
	{ 'Branch of the System', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ '', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0A', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'D0A_DOC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 9	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Documento', .T. }, ; //X3_TITULO
	{ 'Documento', .T. }, ; //X3_TITSPA
	{ 'Document', .T. }, ; //X3_TITENG
	{ 'Documento', .T. }, ; //X3_DESCRIC
	{ 'Documento', .T. }, ; //X3_DESCSPA
	{ 'Document', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '018', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0A', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'D0A_OPERAC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Operação', .T. }, ; //X3_TITULO
	{ 'Operación', .T. }, ; //X3_TITSPA
	{ 'Operation', .T. }, ; //X3_TITENG
	{ 'Operação', .T. }, ; //X3_DESCRIC
	{ 'Operación', .T. }, ; //X3_DESCSPA
	{ 'Operation', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ 'Pertence("12")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Montagem;2=Desmontagem', .T. }, ; //X3_CBOX
	{ '1=Montaje;2=Desmontaje', .T. }, ; //X3_CBOXSPA
	{ '1=Assembly;2=Disassembly', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0A', .T. }, ; //X3_ARQUIVO
	{ '04', .T. }, ; //X3_ORDEM
	{ 'D0A_PRODUT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Produto', .T. }, ; //X3_TITULO
	{ 'Producto', .T. }, ; //X3_TITSPA
	{ 'Product', .T. }, ; //X3_TITENG
	{ 'Produto', .T. }, ; //X3_DESCRIC
	{ 'Producto', .T. }, ; //X3_DESCSPA
	{ 'Product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCPO("SB1")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SB1', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ 'S', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0A', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'D0A_DESC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 40, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Descrição', .T. }, ; //X3_TITULO
	{ 'Descripción', .T. }, ; //X3_TITSPA
	{ 'Description', .T. }, ; //X3_TITENG
	{ 'Descrição do Produto', .T. }, ; //X3_DESCRIC
	{ 'Descripción del producto', .T. }, ; //X3_DESCSPA
	{ 'Product Description', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'If(!INCLUI,Posicione("SB1",1,xFilial("SB1")+D0A->D0A_PRODUT,"B1_DESC") ," ")', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'Posicione("SB1",1,xFilial("SB1")+D0A->D0A_PRODUT,"B1_DESC")', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0A', .T. }, ; //X3_ARQUIVO
	{ '06', .T. }, ; //X3_ORDEM
	{ 'D0A_LOCAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Armazém', .T. }, ; //X3_TITULO
	{ 'Almacén', .T. }, ; //X3_TITSPA
	{ 'Warehouse', .T. }, ; //X3_TITENG
	{ 'Armazém', .T. }, ; //X3_DESCRIC
	{ 'Almacén', .T. }, ; //X3_DESCSPA
	{ 'Warehouse', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCPO("NNR")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'NNR', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '024', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0A', .T. }, ; //X3_ARQUIVO
	{ '07', .T. }, ; //X3_ORDEM
	{ 'D0A_LOTECT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Lote', .T. }, ; //X3_TITULO
	{ 'Lote', .T. }, ; //X3_TITSPA
	{ 'Batch', .T. }, ; //X3_TITENG
	{ 'Lote', .T. }, ; //X3_DESCRIC
	{ 'Lote', .T. }, ; //X3_DESCSPA
	{ 'Batch', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '068', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0A', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'D0A_NUMLOT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sub-Lote', .T. }, ; //X3_TITULO
	{ 'Sublote', .T. }, ; //X3_TITSPA
	{ 'Sub-Batch', .T. }, ; //X3_TITENG
	{ 'Sub-Lote', .T. }, ; //X3_DESCRIC
	{ 'Sublote', .T. }, ; //X3_DESCSPA
	{ 'Sub-Batch', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0A', .T. }, ; //X3_ARQUIVO
	{ '09', .T. }, ; //X3_ORDEM
	{ 'D0A_QTDMOV', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 11, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtd. Movto', .T. }, ; //X3_TITULO
	{ 'Cant. Movto', .T. }, ; //X3_TITSPA
	{ 'Qty Movement', .T. }, ; //X3_TITENG
	{ 'Quantidade movimentação', .T. }, ; //X3_DESCRIC
	{ 'Cantidad movimiento', .T. }, ; //X3_DESCSPA
	{ 'Quantity of Movement', .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99', .T. }, ; //X3_PICTURE
	{ 'Positivo()'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0A', .T. }, ; //X3_ARQUIVO
	{ '10', .T. }, ; //X3_ORDEM
	{ 'D0A_ENDER', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Endereço', .T. }, ; //X3_TITULO
	{ 'Ubicación', .T. }, ; //X3_TITSPA
	{ 'Address', .T. }, ; //X3_TITENG
	{ 'Endereço de transição', .T. }, ; //X3_DESCRIC
	{ 'Ubicación de transición', .T. }, ; //X3_DESCSPA
	{ 'Transiction Address', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SBE', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0A', .T. }, ; //X3_ARQUIVO
	{ '11', .T. }, ; //X3_ORDEM
	{ 'D0A_PROCES', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Processo', .T. }, ; //X3_TITULO
	{ 'Processo', .T. }, ; //X3_TITSPA
	{ 'Process', .T. }, ; //X3_TITENG
	{ 'Processo', .T. }, ; //X3_DESCRIC
	{ 'Processo', .T. }, ; //X3_DESCSPA
	{ 'Process', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ 'Pertence("123")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Estrutura;2=Produto;3=Lote', .T. }, ; //X3_CBOX
	{ '1=Estructura;2=Producto;3=Lote', .T. }, ; //X3_CBOXSPA
	{ '1=Structure;2=Product;3=Batch', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0A', .T. }, ; //X3_ARQUIVO
	{ '12', .T. }, ; //X3_ORDEM
	{ 'D0A_DTMOV', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Dt Movimento', .T. }, ; //X3_TITULO
	{ 'Fch. Movim.', .T. }, ; //X3_TITSPA
	{ 'Mov Dt', .T. }, ; //X3_TITENG
	{ 'Data da movimentação', .T. }, ; //X3_DESCRIC
	{ 'Fch. de movimiento', .T. }, ; //X3_DESCSPA
	{ 'Date of Movement', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela D0B
//
aAdd( aSX3, { ;
	{ 'D0B', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'D0B_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial do Sistema', .T. }, ; //X3_DESCRIC
	{ 'Sucursal', .T. }, ; //X3_DESCSPA
	{ 'Branch of the System', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ '', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0B', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'D0B_DOC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 9	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Documento', .T. }, ; //X3_TITULO
	{ 'Documento', .T. }, ; //X3_TITSPA
	{ 'Document', .T. }, ; //X3_TITENG
	{ 'Documento', .T. }, ; //X3_DESCRIC
	{ 'Documento', .T. }, ; //X3_DESCSPA
	{ 'Document', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '018', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0B', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'D0B_LOCAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Armazém', .T. }, ; //X3_TITULO
	{ 'Almacén', .T. }, ; //X3_TITSPA
	{ 'Warehouse', .T. }, ; //X3_TITENG
	{ 'Armazém', .T. }, ; //X3_DESCRIC
	{ 'Almacén', .T. }, ; //X3_DESCSPA
	{ 'Warehouse', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCPO("NNR")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'NNR', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '024', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0B', .T. }, ; //X3_ARQUIVO
	{ '04', .T. }, ; //X3_ORDEM
	{ 'D0B_PRODUT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Produto', .T. }, ; //X3_TITULO
	{ 'Producto', .T. }, ; //X3_TITSPA
	{ 'Product', .T. }, ; //X3_TITENG
	{ 'Produto', .T. }, ; //X3_DESCRIC
	{ 'Producto', .T. }, ; //X3_DESCSPA
	{ 'Product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCPO("SB1")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SB1', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ 'S', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0B', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'D0B_DESC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 40, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Descrição', .T. }, ; //X3_TITULO
	{ 'Descripción', .T. }, ; //X3_TITSPA
	{ 'Description', .T. }, ; //X3_TITENG
	{ 'Descrição do produto', .T. }, ; //X3_DESCRIC
	{ 'Descripción del producto', .T. }, ; //X3_DESCSPA
	{ 'Product Description', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'If(!INCLUI,Posicione("SB1",1,xFilial("SB1")+D0B->D0B_PRODUT,"B1_DESC") ," ")', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'Posicione("SB1",1,xFilial("SB1")+D0B->D0B_PRODUT,"B1_DESC")', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0B', .T. }, ; //X3_ARQUIVO
	{ '06', .T. }, ; //X3_ORDEM
	{ 'D0B_LOTECT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Lote', .T. }, ; //X3_TITULO
	{ 'Lote', .T. }, ; //X3_TITSPA
	{ 'Batch', .T. }, ; //X3_TITENG
	{ 'Lote', .T. }, ; //X3_DESCRIC
	{ 'Lote', .T. }, ; //X3_DESCSPA
	{ 'Batch', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '068', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0B', .T. }, ; //X3_ARQUIVO
	{ '07', .T. }, ; //X3_ORDEM
	{ 'D0B_NUMLOT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sub-Lote', .T. }, ; //X3_TITULO
	{ 'Sublote', .T. }, ; //X3_TITSPA
	{ 'Sub-Batch', .T. }, ; //X3_TITENG
	{ 'Sub-Lote', .T. }, ; //X3_DESCRIC
	{ 'Sublote', .T. }, ; //X3_DESCSPA
	{ 'Sub-Batch', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0B', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'D0B_ENDORI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'End. Origem', .T. }, ; //X3_TITULO
	{ 'Ubic. Origen', .T. }, ; //X3_TITSPA
	{ 'Origin Addre', .T. }, ; //X3_TITENG
	{ 'Endereço Origem', .T. }, ; //X3_DESCRIC
	{ 'Ubicación origen', .T. }, ; //X3_DESCSPA
	{ 'Origin Address', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SBE', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0B', .T. }, ; //X3_ARQUIVO
	{ '09', .T. }, ; //X3_ORDEM
	{ 'D0B_QUANT', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 11, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Quantidade', .T. }, ; //X3_TITULO
	{ 'Cantidad', .T. }, ; //X3_TITSPA
	{ 'Quantity', .T. }, ; //X3_TITENG
	{ 'Quantidade', .T. }, ; //X3_DESCRIC
	{ 'Cantidad', .T. }, ; //X3_DESCSPA
	{ 'Quantity', .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99', .T. }, ; //X3_PICTURE
	{ 'Positivo()'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0B', .T. }, ; //X3_ARQUIVO
	{ '11', .T. }, ; //X3_ORDEM
	{ 'D0B_TIPMOV', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Tip. Mov.', .T. }, ; //X3_TITULO
	{ 'Tip. Mov.', .T. }, ; //X3_TITSPA
	{ 'Trans Tp', .T. }, ; //X3_TITENG
	{ 'Tipo Movimento', .T. }, ; //X3_DESCRIC
	{ 'Tipo movimiento', .T. }, ; //X3_DESCSPA
	{ 'Transaction Type', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("12")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0B', .T. }, ; //X3_ARQUIVO
	{ '12', .T. }, ; //X3_ORDEM
	{ 'D0B_ENDDES', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'End. Destino', .T. }, ; //X3_TITULO
	{ 'Ubic. Destin', .T. }, ; //X3_TITSPA
	{ 'Dest Address', .T. }, ; //X3_TITENG
	{ 'Endereço destino', .T. }, ; //X3_DESCRIC
	{ 'Ubicación destino', .T. }, ; //X3_DESCSPA
	{ 'Destination Address', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SBE', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0B', .T. }, ; //X3_ARQUIVO
	{ '13', .T. }, ; //X3_ORDEM
	{ 'D0B_PRDORI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Prd. Origem', .T. }, ; //X3_TITULO
	{ 'Prd. Origem', .T. }, ; //X3_TITSPA
	{ 'Origin Prod', .T. }, ; //X3_TITENG
	{ 'Produto Origem', .T. }, ; //X3_DESCRIC
	{ 'Producto origen', .T. }, ; //X3_DESCSPA
	{ 'Origin Product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCPO("SB1")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SB1', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0B', .T. }, ; //X3_ARQUIVO
	{ '14', .T. }, ; //X3_ORDEM
	{ 'D0B_CTRL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Ord Controle', .T. }, ; //X3_TITULO
	{ 'Ord Control', .T. }, ; //X3_TITSPA
	{ 'Contr Order', .T. }, ; //X3_TITENG
	{ 'Ordem de controle', .T. }, ; //X3_DESCRIC
	{ 'Orden de control', .T. }, ; //X3_DESCSPA
	{ 'Control Order', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0B', .T. }, ; //X3_ARQUIVO
	{ '15', .T. }, ; //X3_ORDEM
	{ 'D0B_IDDCF', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Id DCF', .T. }, ; //X3_TITULO
	{ 'Id DCF', .T. }, ; //X3_TITSPA
	{ 'Id DCF', .T. }, ; //X3_TITENG
	{ 'Identificação DCF', .T. }, ; //X3_DESCRIC
	{ 'Identificación DCF', .T. }, ; //X3_DESCSPA
	{ 'Identification DCF', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela D0C
//
aAdd( aSX3, { ;
	{ 'D0C', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'D0C_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial do Sistema', .T. }, ; //X3_DESCRIC
	{ 'Sucursal', .T. }, ; //X3_DESCSPA
	{ 'Branch of the System', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0C', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'D0C_DOC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 9	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Documento', .T. }, ; //X3_TITULO
	{ 'Documento', .T. }, ; //X3_TITSPA
	{ 'Document', .T. }, ; //X3_TITENG
	{ 'Documento', .T. }, ; //X3_DESCRIC
	{ 'Documento', .T. }, ; //X3_DESCSPA
	{ 'Document', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0C', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'D0C_PRODUT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Produto', .T. }, ; //X3_TITULO
	{ 'Producto', .T. }, ; //X3_TITSPA
	{ 'Product', .T. }, ; //X3_TITENG
	{ 'Produto', .T. }, ; //X3_DESCRIC
	{ 'Producto', .T. }, ; //X3_DESCSPA
	{ 'Product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCpo("SB1")', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SB1', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ 'S', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0C', .T. }, ; //X3_ARQUIVO
	{ '04', .T. }, ; //X3_ORDEM
	{ 'D0C_DESC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 40, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Descrição', .T. }, ; //X3_TITULO
	{ 'Descripción', .T. }, ; //X3_TITSPA
	{ 'Description', .T. }, ; //X3_TITENG
	{ 'Descrição do produto', .T. }, ; //X3_DESCRIC
	{ 'Descripción del producto', .T. }, ; //X3_DESCSPA
	{ 'Product Description', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'If(!INCLUI,Posicione("SB1",1,xFilial("SB1")+D0C->D0C_PRODUT,"B1_DESC") ," ")', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'Posicione("SB1",1,xFilial("SB1")+D0C->D0C_PRODUT,"B1_DESC")', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0C', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'D0C_LOTECT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Lote', .T. }, ; //X3_TITULO
	{ 'Lote', .T. }, ; //X3_TITSPA
	{ 'Batch', .T. }, ; //X3_TITENG
	{ 'Lote', .T. }, ; //X3_DESCRIC
	{ 'Lote', .T. }, ; //X3_DESCSPA
	{ 'Batch', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0C', .T. }, ; //X3_ARQUIVO
	{ '06', .T. }, ; //X3_ORDEM
	{ 'D0C_NUMLOT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sub-Lote', .T. }, ; //X3_TITULO
	{ 'Sublote', .T. }, ; //X3_TITSPA
	{ 'Sub-Batch', .T. }, ; //X3_TITENG
	{ 'Sub-Lote', .T. }, ; //X3_DESCRIC
	{ 'Sublote', .T. }, ; //X3_DESCSPA
	{ 'Sub-Batch', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0C', .T. }, ; //X3_ARQUIVO
	{ '07', .T. }, ; //X3_ORDEM
	{ 'D0C_RATEIO', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ ' % Rateio', .T. }, ; //X3_TITULO
	{ ' % Prorrat', .T. }, ; //X3_TITSPA
	{ ' % Apportion', .T. }, ; //X3_TITENG
	{ 'Porcentagem de rateio', .T. }, ; //X3_DESCRIC
	{ 'Porcentaje de prorrateo', .T. }, ; //X3_DESCSPA
	{ 'Apportion Percentage', .T. }, ; //X3_DESCENG
	{ '@E 999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela DCS
//
aAdd( aSX3, { ;
	{ 'DCS', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'DCS_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial do Sistema', .T. }, ; //X3_DESCRIC
	{ 'Sucursal del Sistema', .T. }, ; //X3_DESCSPA
	{ 'System Branch', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCS', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'DCS_CODMNT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cód Montagem', .T. }, ; //X3_TITULO
	{ 'Cód Montaje', .T. }, ; //X3_TITSPA
	{ 'Assem Code', .T. }, ; //X3_TITENG
	{ 'Código da montagem', .T. }, ; //X3_DESCRIC
	{ 'Código del montaje', .T. }, ; //X3_DESCSPA
	{ 'Assembly Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCS', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'DCS_CARGA', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Carga', .T. }, ; //X3_TITULO
	{ 'Carga', .T. }, ; //X3_TITSPA
	{ 'Load', .T. }, ; //X3_TITENG
	{ 'Numero da Carga', .T. }, ; //X3_DESCRIC
	{ 'Numero de la Carga', .T. }, ; //X3_DESCSPA
	{ 'Load Number', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'S', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '2', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'S', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCS', .T. }, ; //X3_ARQUIVO
	{ '04', .T. }, ; //X3_ORDEM
	{ 'DCS_PEDIDO', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Pedido', .T. }, ; //X3_TITULO
	{ 'Pedido', .T. }, ; //X3_TITSPA
	{ 'Order', .T. }, ; //X3_TITENG
	{ 'Número do Pedido', .T. }, ; //X3_DESCRIC
	{ 'Numero del Pedido', .T. }, ; //X3_DESCSPA
	{ 'Order Number', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'S', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '2', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'S', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCS', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'DCS_STATUS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Status', .T. }, ; //X3_TITULO
	{ 'Estatus', .T. }, ; //X3_TITSPA
	{ 'Status', .T. }, ; //X3_TITENG
	{ 'Status do Documento', .T. }, ; //X3_DESCRIC
	{ 'Estatus del Documento', .T. }, ; //X3_DESCSPA
	{ 'Document Status', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("123")'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(129) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Não Iniciado;2=Em Andamento;3=Finalizado', .T. }, ; //X3_CBOX
	{ '1=Nao Iniciado;2=Em Andamento;3=Finalizado', .T. }, ; //X3_CBOXSPA
	{ '1=Nao Iniciado;2=Em Andamento;3=Finalizado', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCS', .T. }, ; //X3_ARQUIVO
	{ '06', .T. }, ; //X3_ORDEM
	{ 'DCS_DATA', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Data', .T. }, ; //X3_TITULO
	{ 'Fecha', .T. }, ; //X3_TITSPA
	{ 'Date', .T. }, ; //X3_TITENG
	{ 'Data da Geração', .T. }, ; //X3_DESCRIC
	{ 'Fecha de Generacion', .T. }, ; //X3_DESCSPA
	{ 'Generation Date', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCS', .T. }, ; //X3_ARQUIVO
	{ '07', .T. }, ; //X3_ORDEM
	{ 'DCS_HORA', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Hora Geração', .T. }, ; //X3_TITULO
	{ 'Hora Generac', .T. }, ; //X3_TITSPA
	{ 'Gener. Time', .T. }, ; //X3_TITENG
	{ 'Hora da Geração do Pedido', .T. }, ; //X3_DESCRIC
	{ 'Hora Gracion Pedido', .T. }, ; //X3_DESCSPA
	{ 'Order Generation Time', .T. }, ; //X3_DESCENG
	{ '99:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCS', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'DCS_QTORIG', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtd. Origem', .T. }, ; //X3_TITULO
	{ 'Ctd Origen', .T. }, ; //X3_TITSPA
	{ 'Origin Qty', .T. }, ; //X3_TITENG
	{ 'Quantidade Origem', .T. }, ; //X3_DESCRIC
	{ 'Cantidad Origen', .T. }, ; //X3_DESCSPA
	{ 'Origin Quantity', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCS', .T. }, ; //X3_ARQUIVO
	{ '09', .T. }, ; //X3_ORDEM
	{ 'DCS_QTSEPA', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtd.Separada', .T. }, ; //X3_TITULO
	{ 'Cant Separad', .T. }, ; //X3_TITSPA
	{ 'Amt. Picked', .T. }, ; //X3_TITENG
	{ 'Quantidade Separada', .T. }, ; //X3_DESCRIC
	{ 'Cantidad Separada', .T. }, ; //X3_DESCSPA
	{ 'Amount Picked', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCS', .T. }, ; //X3_ARQUIVO
	{ '10', .T. }, ; //X3_ORDEM
	{ 'DCS_QTEMBA', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtd.Emba', .T. }, ; //X3_TITULO
	{ 'Cant Embal.', .T. }, ; //X3_TITSPA
	{ 'Amt. Packed', .T. }, ; //X3_TITENG
	{ 'Quantidade Embalada', .T. }, ; //X3_DESCRIC
	{ 'Cantidad Embalada', .T. }, ; //X3_DESCSPA
	{ 'Amount Packed', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(129) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCS', .T. }, ; //X3_ARQUIVO
	{ '11', .T. }, ; //X3_ORDEM
	{ 'DCS_LIBPED', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Lib. Pedido', .T. }, ; //X3_TITULO
	{ 'Lib. Pedido', .T. }, ; //X3_TITSPA
	{ 'Ord. Release', .T. }, ; //X3_TITENG
	{ 'Liberação de Pedido', .T. }, ; //X3_DESCRIC
	{ 'Liberación de Pedido', .T. }, ; //X3_DESCSPA
	{ 'Order Release', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("123456")'												, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Tarefa Separação;2=Tarefa Conferência;3=Conferência Expedição;4=Liberação Manual;5=Romaneio Embarque;6=Montagem Volume', .F. }, ; //X3_CBOX
	{ '', .F. }, ; //X3_CBOXSPA
	{ '', .F. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ '', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCS', .T. }, ; //X3_ARQUIVO
	{ '14', .T. }, ; //X3_ORDEM
	{ 'DCS_MNTEXC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Mt. Vol. Ex.', .T. }, ; //X3_TITULO
	{ 'Mt. Vol. Ex.', .T. }, ; //X3_TITSPA
	{ 'Ex Vol Assem', .T. }, ; //X3_TITENG
	{ 'Montagem Volume Exclusiva', .T. }, ; //X3_DESCRIC
	{ 'Montaje Volumen Exclusiva', .T. }, ; //X3_DESCSPA
	{ 'Exclusive Volume Assembly', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("0123")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"0"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '0=Não;1=Por Carga;2=Por Pedido;3=Por Loja/Cliente', .T. }, ; //X3_CBOX
	{ '0=No;1=Por Carga;2=Por Pedido;3=Por Tienda/Cliente', .T. }, ; //X3_CBOXSPA
	{ '0=No;1=Per Cargo;2=Per Order;3=Per Store/Customer', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela DCT
//
aAdd( aSX3, { ;
	{ 'DCT', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'DCT_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial do Sistema', .T. }, ; //X3_DESCRIC
	{ 'Sucursal de Sistema', .T. }, ; //X3_DESCSPA
	{ 'System Branch', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCT', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'DCT_CODMNT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cod Montagem', .T. }, ; //X3_TITULO
	{ 'Cód Montaje', .T. }, ; //X3_TITSPA
	{ 'Assem Code', .T. }, ; //X3_TITENG
	{ 'Código da Montagem', .T. }, ; //X3_DESCRIC
	{ 'Código del moontaje', .T. }, ; //X3_DESCSPA
	{ 'Assembly Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCT', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'DCT_CARGA', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Carga', .T. }, ; //X3_TITULO
	{ 'Carga', .T. }, ; //X3_TITSPA
	{ 'Load', .T. }, ; //X3_TITENG
	{ 'Número da Carga', .T. }, ; //X3_DESCRIC
	{ 'Numero de la Carga', .T. }, ; //X3_DESCSPA
	{ 'Load Number', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'S', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '2', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'S', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCT', .T. }, ; //X3_ARQUIVO
	{ '04', .T. }, ; //X3_ORDEM
	{ 'DCT_PEDIDO', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Pedido', .T. }, ; //X3_TITULO
	{ 'Pedido', .T. }, ; //X3_TITSPA
	{ 'Order', .T. }, ; //X3_TITENG
	{ 'Número do Pedido', .T. }, ; //X3_DESCRIC
	{ 'Numero del Pedido', .T. }, ; //X3_DESCSPA
	{ 'Order Number', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'S', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '2', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'S', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCT', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'DCT_PRDORI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Prd. Origem', .T. }, ; //X3_TITULO
	{ 'Prd. Origen', .T. }, ; //X3_TITSPA
	{ 'Origin Prod', .T. }, ; //X3_TITENG
	{ 'Produto origem', .T. }, ; //X3_DESCRIC
	{ 'Producto origen', .T. }, ; //X3_DESCSPA
	{ 'Origin Product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCPO("SB1")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SB1', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCT', .T. }, ; //X3_ARQUIVO
	{ '06', .T. }, ; //X3_ORDEM
	{ 'DCT_CODPRO', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cód.Produto', .T. }, ; //X3_TITULO
	{ 'Cod.Producto', .T. }, ; //X3_TITSPA
	{ 'Product Code', .T. }, ; //X3_TITENG
	{ 'Código do Produto', .T. }, ; //X3_DESCRIC
	{ 'Codigo de Producto', .T. }, ; //X3_DESCSPA
	{ 'Product Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCPO("SB1")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(129) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SB1', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCT', .T. }, ; //X3_ARQUIVO
	{ '07', .T. }, ; //X3_ORDEM
	{ 'DCT_DESCR', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 40, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'Descrição', .T. }, ; //X3_TITULO
	{ 'Descripción', .T. }, ; //X3_TITSPA
	{ 'Description', .T. }, ; //X3_TITENG
	{ 'Descrição do produto', .T. }, ; //X3_DESCRIC
	{ 'Descripción del producto', .T. }, ; //X3_DESCSPA
	{ 'Product Description', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'POSICIONE("SB1",1,XFILIAL("SB1")+DCT->DCT_CODPRO,"B1_DESC")', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'POSICIONE("SB1",1,XFILIAL("SB1")+DCT->DCT_CODPRO,"B1_DESC")', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCT', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'DCT_LOTE', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Lote', .T. }, ; //X3_TITULO
	{ 'Lote', .T. }, ; //X3_TITSPA
	{ 'Lot', .T. }, ; //X3_TITENG
	{ 'Número do Lote', .T. }, ; //X3_DESCRIC
	{ 'Numero de Lote', .T. }, ; //X3_DESCSPA
	{ 'Lot Number', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(129) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '068', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCT', .T. }, ; //X3_ARQUIVO
	{ '09', .T. }, ; //X3_ORDEM
	{ 'DCT_SUBLOT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'SubLote', .T. }, ; //X3_TITULO
	{ 'Sublote', .T. }, ; //X3_TITSPA
	{ 'SubLot', .T. }, ; //X3_TITENG
	{ 'Número do Sublote', .T. }, ; //X3_DESCRIC
	{ 'Numero de Sublote', .T. }, ; //X3_DESCSPA
	{ 'SubLot Number', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(129) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCT', .T. }, ; //X3_ARQUIVO
	{ '10', .T. }, ; //X3_ORDEM
	{ 'DCT_STATUS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Status', .T. }, ; //X3_TITULO
	{ 'Estatus', .T. }, ; //X3_TITSPA
	{ 'Status', .T. }, ; //X3_TITENG
	{ 'Status da Sequência Docto', .T. }, ; //X3_DESCRIC
	{ 'Estatus de Secuencia Docu', .T. }, ; //X3_DESCSPA
	{ 'Docmt. Sequence Status', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(129) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Não Iniciado;2=Em Andamento;3=Finalizado', .T. }, ; //X3_CBOX
	{ '1=No Iniciado;2=En Andamiento;3=Finalizado', .T. }, ; //X3_CBOXSPA
	{ '1=Not Started;2=In Progress;3=Completed', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCT', .T. }, ; //X3_ARQUIVO
	{ '11', .T. }, ; //X3_ORDEM
	{ 'DCT_DATA', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Data Geração', .T. }, ; //X3_TITULO
	{ 'Fecha de Generacion', .T. }, ; //X3_TITSPA
	{ 'Generation Date', .T. }, ; //X3_TITENG
	{ 'Data Geração', .T. }, ; //X3_DESCRIC
	{ 'Fecha de Generacion', .T. }, ; //X3_DESCSPA
	{ 'Generation Date', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCT', .T. }, ; //X3_ARQUIVO
	{ '12', .T. }, ; //X3_ORDEM
	{ 'DCT_HORA', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 8 , .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Hora Geração', .T. }, ; //X3_TITULO
	{ 'Hora Generac', .T. }, ; //X3_TITSPA
	{ 'Gen Time', .T. }, ; //X3_TITENG
	{ 'Hora Geração', .T. }, ; //X3_DESCRIC
	{ 'Hora de generación', .T. }, ; //X3_DESCSPA
	{ 'Generation Time', .T. }, ; //X3_DESCENG
	{ '99:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCT', .T. }, ; //X3_ARQUIVO
	{ '13', .T. }, ; //X3_ORDEM
	{ 'DCT_QTORIG', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtd. Origem', .T. }, ; //X3_TITULO
	{ 'Ctd Origen', .T. }, ; //X3_TITSPA
	{ 'Origin Qty', .T. }, ; //X3_TITENG
	{ 'Quantidade Origem', .T. }, ; //X3_DESCRIC
	{ 'Cantidad Origen', .T. }, ; //X3_DESCSPA
	{ 'Origin Amount', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCT', .T. }, ; //X3_ARQUIVO
	{ '14', .T. }, ; //X3_ORDEM
	{ 'DCT_QTSEPA', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtd.Separada', .T. }, ; //X3_TITULO
	{ 'Cant.Separ.', .T. }, ; //X3_TITSPA
	{ 'Separat. Amt', .T. }, ; //X3_TITENG
	{ 'Quantidade Separada', .T. }, ; //X3_DESCRIC
	{ 'Cantidad Separada', .T. }, ; //X3_DESCSPA
	{ 'Amount Separated', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(129) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(190) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCT', .T. }, ; //X3_ARQUIVO
	{ '15', .T. }, ; //X3_ORDEM
	{ 'DCT_QTEMBA', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtd.Embalada', .T. }, ; //X3_TITULO
	{ 'Cant. Entrad', .T. }, ; //X3_TITSPA
	{ 'Pack. Amt.', .T. }, ; //X3_TITENG
	{ 'Quantidade Embalada', .T. }, ; //X3_DESCRIC
	{ 'Cantidad Empaquetada', .T. }, ; //X3_DESCSPA
	{ 'Packed Amount', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(129) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(190) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela DCU
//
aAdd( aSX3, { ;
	{ 'DCU', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'DCU_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial do Sistema', .T. }, ; //X3_DESCRIC
	{ 'Sucursal del Sistema', .T. }, ; //X3_DESCSPA
	{ 'System Branch', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCU', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'DCU_CODMNT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cód Montagem', .T. }, ; //X3_TITULO
	{ 'Cód Montaje', .T. }, ; //X3_TITSPA
	{ 'Assemb Code', .T. }, ; //X3_TITENG
	{ 'Código da montagem', .T. }, ; //X3_DESCRIC
	{ 'Código del montaje', .T. }, ; //X3_DESCSPA
	{ 'Assemble Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCU', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'DCU_CARGA', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Carga', .T. }, ; //X3_TITULO
	{ 'Carga', .T. }, ; //X3_TITSPA
	{ 'Load', .T. }, ; //X3_TITENG
	{ 'Número da Carga', .T. }, ; //X3_DESCRIC
	{ 'Numero de la Carga', .T. }, ; //X3_DESCSPA
	{ 'Load Number', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'S', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '2', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'S', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCU', .T. }, ; //X3_ARQUIVO
	{ '04', .T. }, ; //X3_ORDEM
	{ 'DCU_PEDIDO', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Pedido', .T. }, ; //X3_TITULO
	{ 'Pedido', .T. }, ; //X3_TITSPA
	{ 'Order', .T. }, ; //X3_TITENG
	{ 'Número do Pedido', .T. }, ; //X3_DESCRIC
	{ 'Numero del Pedido', .T. }, ; //X3_DESCSPA
	{ 'Order Number', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'S', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '2', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'S', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCU', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'DCU_CODVOL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cód.Volume', .T. }, ; //X3_TITULO
	{ 'Cod.Volum.', .T. }, ; //X3_TITSPA
	{ 'Vol. Cd.', .T. }, ; //X3_TITENG
	{ 'Código do Volume', .T. }, ; //X3_DESCRIC
	{ 'Codigo del Volumen', .T. }, ; //X3_DESCSPA
	{ 'Volume Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'S', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'S', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCU', .T. }, ; //X3_ARQUIVO
	{ '06', .T. }, ; //X3_ORDEM
	{ 'DCU_DATINI', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Data Início', .T. }, ; //X3_TITULO
	{ 'Fch Inicio', .T. }, ; //X3_TITSPA
	{ 'St Dt', .T. }, ; //X3_TITENG
	{ 'Data Início', .T. }, ; //X3_DESCRIC
	{ 'Fecha Inicio', .T. }, ; //X3_DESCSPA
	{ 'Start Date', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCU', .T. }, ; //X3_ARQUIVO
	{ '07', .T. }, ; //X3_ORDEM
	{ 'DCU_HORINI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Hora Início', .T. }, ; //X3_TITULO
	{ 'Hora Inicio', .T. }, ; //X3_TITSPA
	{ 'Start Time', .T. }, ; //X3_TITENG
	{ 'Hora Início', .T. }, ; //X3_DESCRIC
	{ 'Hora Inicio', .T. }, ; //X3_DESCSPA
	{ 'Start Time', .T. }, ; //X3_DESCENG
	{ '99:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCU', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'DCU_DATFIM', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Data Fim', .T. }, ; //X3_TITULO
	{ 'Fch Fin', .T. }, ; //X3_TITSPA
	{ 'End Dt', .T. }, ; //X3_TITENG
	{ 'Data fim', .T. }, ; //X3_DESCRIC
	{ 'Fecha Final', .T. }, ; //X3_DESCSPA
	{ 'End Date', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCU', .T. }, ; //X3_ARQUIVO
	{ '09', .T. }, ; //X3_ORDEM
	{ 'DCU_HORFIM', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Hora Fim', .T. }, ; //X3_TITULO
	{ 'Hora Fin', .T. }, ; //X3_TITSPA
	{ 'End Time', .T. }, ; //X3_TITENG
	{ 'Hora fim', .T. }, ; //X3_DESCRIC
	{ 'Hora Fin', .T. }, ; //X3_DESCSPA
	{ 'End Time', .T. }, ; //X3_DESCENG
	{ '99:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCU', .T. }, ; //X3_ARQUIVO
	{ '10', .T. }, ; //X3_ORDEM
	{ 'DCU_TMPMNT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 9	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Tempo Movto', .T. }, ; //X3_TITULO
	{ 'Tiempo Movto', .T. }, ; //X3_TITSPA
	{ 'Move Time', .T. }, ; //X3_TITENG
	{ 'Tempo movimento', .T. }, ; //X3_DESCRIC
	{ 'Tiempo del movimiento', .T. }, ; //X3_DESCSPA
	{ 'Movement Time', .T. }, ; //X3_DESCENG
	{ '999:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'CalcTmpMov(DCU->DCU_DATINI, DCU->DCU_DATFIM, DCU->DCU_HORINI, DCU->DCU_HORFIM,3)', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'CalcTmpMov(DCU->DCU_DATINI, DCU->DCU_DATFIM, DCU->DCU_HORINI, DCU->DCU_HORFIM,3)', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCU', .T. }, ; //X3_ARQUIVO
	{ '11', .T. }, ; //X3_ORDEM
	{ 'DCU_IMPETI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Flag.Imp.Eti', .T. }, ; //X3_TITULO
	{ 'Flag.Imp.Eti', .T. }, ; //X3_TITSPA
	{ 'Lbl Prt Flag', .T. }, ; //X3_TITENG
	{ 'Flag de Impr.Etiqueta', .T. }, ; //X3_DESCRIC
	{ 'Flag de Impr.Etiqueta', .T. }, ; //X3_DESCSPA
	{ 'Label Printing Flag', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(129) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '0=Não Impresso;1=Impresso', .T. }, ; //X3_CBOX
	{ '0=Noi Impreso;1=Impreso', .T. }, ; //X3_CBOXSPA
	{ '0=Not Printed;1=Printed', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCU', .T. }, ; //X3_ARQUIVO
	{ '12', .T. }, ; //X3_ORDEM
	{ 'DCU_ROMEMB', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Romaneio Emb', .T. }, ; //X3_TITULO
	{ 'List Embarq', .T. }, ; //X3_TITSPA
	{ 'Ship PackLis', .T. }, ; //X3_TITENG
	{ 'Romaneio de Embarque WMS', .T. }, ; //X3_DESCRIC
	{ 'Lista de Embarque WMS', .T. }, ; //X3_DESCSPA
	{ 'WMS Shipment Pack List', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'S', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'S', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
//
// Campos Tabela SC9
//
aAdd( aSX3, { ;
	{ 'SC9', .T. }, ; //X3_ARQUIVO
	{ '63', .T. }, ; //X3_ORDEM
	{ 'C9_ROMEMB', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Romaneio Emb', .T. }, ; //X3_TITULO
	{ 'List Embarq', .T. }, ; //X3_TITSPA
	{ 'Ship PackLis', .T. }, ; //X3_TITENG
	{ 'Romaneio de Embarque WMS', .T. }, ; //X3_DESCRIC
	{ 'Lista de Embarque WMS', .T. }, ; //X3_DESCSPA
	{ 'WMS Shipment Pack List', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'S', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'S', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
//
// Campos Tabela D0F
//
aAdd( aSX3, { ;
	{ 'D0F', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'D0F_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial do sistema', .T. }, ; //X3_DESCRIC
	{ 'Sucursal del sistema', .T. }, ; //X3_DESCSPA
	{ 'System branch', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0F', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'D0F_CODDIS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cód. Distrib', .T. }, ; //X3_TITULO
	{ 'Cod. Distrib', .T. }, ; //X3_TITSPA
	{ 'Distr Code', .T. }, ; //X3_TITENG
	{ 'Código da distribuição', .T. }, ; //X3_DESCRIC
	{ 'Codigo de distribucion', .T. }, ; //X3_DESCSPA
	{ 'Distribution code', .T. }, ; //X3_DESCENG
	{ '999999', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0F', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'D0F_ENDER', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Endereco', .T. }, ; //X3_TITULO
	{ 'Ubicación', .T. }, ; //X3_TITSPA
	{ 'Address', .T. }, ; //X3_TITENG
	{ 'Endereço destino', .T. }, ; //X3_DESCRIC
	{ 'Ubicación destino', .T. }, ; //X3_DESCSPA
	{ 'Destination Address', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SBE', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0F', .T. }, ; //X3_ARQUIVO
	{ '04', .T. }, ; //X3_ORDEM
	{ 'D0F_QTDDIS', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 11, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtde Distr', .T. }, ; //X3_TITULO
	{ 'Ctd Distr', .T. }, ; //X3_TITSPA
	{ 'Qty Distr', .T. }, ; //X3_TITENG
	{ 'Quantidade distribuída', .T. }, ; //X3_DESCRIC
	{ 'Cantidad distribuida', .T. }, ; //X3_DESCSPA
	{ 'Distributed Quantity', .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0F', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'D0F_DOC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 9	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Documento', .T. }, ; //X3_TITULO
	{ 'Documento', .T. }, ; //X3_TITSPA
	{ 'Document', .T. }, ; //X3_TITENG
	{ 'Número do doc. de entrada', .T. }, ; //X3_DESCRIC
	{ 'Numero de doc. de entrada', .T. }, ; //X3_DESCSPA
	{ 'Inflow doc number', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '018', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0F', .T. }, ; //X3_ARQUIVO
	{ '06', .T. }, ; //X3_ORDEM
	{ 'D0F_SDOC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Série', .T. }, ; //X3_TITULO
	{ 'Serie', .T. }, ; //X3_TITSPA
	{ 'Series', .T. }, ; //X3_TITENG
	{ 'Série do doc. de entrada', .T. }, ; //X3_DESCRIC
	{ 'Serie del doc. de entrada', .T. }, ; //X3_DESCSPA
	{ 'Inflow Doc Series', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0F', .T. }, ; //X3_ARQUIVO
	{ '07', .T. }, ; //X3_ORDEM
	{ 'D0F_FORNEC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Fornecedor', .T. }, ; //X3_TITULO
	{ 'Proveedor', .T. }, ; //X3_TITSPA
	{ 'Supplier', .T. }, ; //X3_TITENG
	{ 'Fornecedor', .T. }, ; //X3_DESCRIC
	{ 'Proveedor', .T. }, ; //X3_DESCSPA
	{ 'Supplier', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ "ExistCPO('SA2')"													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SA2', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '001', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0F', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'D0F_LOJA', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Loja', .T. }, ; //X3_TITULO
	{ 'Tienda', .T. }, ; //X3_TITSPA
	{ 'Store', .T. }, ; //X3_TITENG
	{ 'Loja', .T. }, ; //X3_DESCRIC
	{ 'Tienda', .T. }, ; //X3_DESCSPA
	{ 'Store', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '002', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0F', .T. }, ; //X3_ARQUIVO
	{ '09', .T. }, ; //X3_ORDEM
	{ 'D0F_DTEMIS', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Data Emissão', .T. }, ; //X3_TITULO
	{ 'Fecha Emisio', .T. }, ; //X3_TITSPA
	{ 'Issue Date', .T. }, ; //X3_TITENG
	{ 'Data emissão doc. entrada', .T. }, ; //X3_DESCRIC
	{ 'Fecha emision doc. entrad', .T. }, ; //X3_DESCSPA
	{ 'Inflow doc issue date', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0F', .T. }, ; //X3_ARQUIVO
	{ '10', .T. }, ; //X3_ORDEM
	{ 'D0F_SERIE', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Id Controle', .T. }, ; //X3_TITULO
	{ 'Id Control', .T. }, ; //X3_TITSPA
	{ 'Control ID', .T. }, ; //X3_TITENG
	{ 'Id controle da série', .T. }, ; //X3_DESCRIC
	{ 'Id control de serie', .T. }, ; //X3_DESCSPA
	{ 'Series Control ID', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0F', .T. }, ; //X3_ARQUIVO
	{ '11', .T. }, ; //X3_ORDEM
	{ 'D0F_LOCAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Armazém', .T. }, ; //X3_TITULO
	{ 'Almacen', .T. }, ; //X3_TITSPA
	{ 'Warehouse', .T. }, ; //X3_TITENG
	{ 'Armazém', .T. }, ; //X3_DESCRIC
	{ 'Almacen', .T. }, ; //X3_DESCSPA
	{ 'Warehouse', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ "ExistCPO('NNR')"													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'NNR', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '024', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0F', .T. }, ; //X3_ARQUIVO
	{ '12', .T. }, ; //X3_ORDEM
	{ 'D0F_ITEM', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 4	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Item', .T. }, ; //X3_TITULO
	{ 'Item', .T. }, ; //X3_TITSPA
	{ 'Item', .T. }, ; //X3_TITENG
	{ 'Item do documento', .T. }, ; //X3_DESCRIC
	{ 'Item del documento', .T. }, ; //X3_DESCSPA
	{ 'Document Item', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0F', .T. }, ; //X3_ARQUIVO
	{ '13', .T. }, ; //X3_ORDEM
	{ 'D0F_PRODUT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Produto', .T. }, ; //X3_TITULO
	{ 'Producto', .T. }, ; //X3_TITSPA
	{ 'Product', .T. }, ; //X3_TITENG
	{ 'Produto', .T. }, ; //X3_DESCRIC
	{ 'Producto', .T. }, ; //X3_DESCSPA
	{ 'Product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ "ExistCPO('SB1')"													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SB1', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ 'S', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0F', .T. }, ; //X3_ARQUIVO
	{ '14', .T. }, ; //X3_ORDEM
	{ 'D0F_LOTECT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Lote', .T. }, ; //X3_TITULO
	{ 'Tienda', .T. }, ; //X3_TITSPA
	{ 'Lot', .T. }, ; //X3_TITENG
	{ 'Lote', .T. }, ; //X3_DESCRIC
	{ 'Lote', .T. }, ; //X3_DESCSPA
	{ 'Lot', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '068', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0F', .T. }, ; //X3_ARQUIVO
	{ '15', .T. }, ; //X3_ORDEM
	{ 'D0F_NUMLOT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sub-Lote', .T. }, ; //X3_TITULO
	{ 'Sublote', .T. }, ; //X3_TITSPA
	{ 'Sub-Lot', .T. }, ; //X3_TITENG
	{ 'Sub-Lote', .T. }, ; //X3_DESCRIC
	{ 'Sublote', .T. }, ; //X3_DESCSPA
	{ 'Sub-Lot', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0F', .T. }, ; //X3_ARQUIVO
	{ '16', .T. }, ; //X3_ORDEM
	{ 'D0F_QTDDI2', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 11, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt Dis 2UM', .T. }, ; //X3_TITULO
	{ 'Ct Dis 2UM', .T. }, ; //X3_TITSPA
	{ 'Qt Dis 2UM', .T. }, ; //X3_TITENG
	{ 'Quantidade Distrib 2 UM', .T. }, ; //X3_DESCRIC
	{ 'Cantidad Distrib 2 UM', .T. }, ; //X3_DESCSPA
	{ 'Qty Distrb 2 UM', .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela D0D
//
aAdd( aSX3, { ;
	{ 'D0D', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'D0D_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial do Sistema', .T. }, ; //X3_DESCRIC
	{ 'Sucursal', .T. }, ; //X3_DESCSPA
	{ 'Branch of the System', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ '', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0D', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'D0D_CODDIS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Distribuição', .T. }, ; //X3_TITULO
	{ 'Distribución', .T. }, ; //X3_TITSPA
	{ 'Distribution', .T. }, ; //X3_TITENG
	{ 'Distribuição da Separação', .T. }, ; //X3_DESCRIC
	{ 'Distribución separación', .T. }, ; //X3_DESCSPA
	{ 'Separation Distribution', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0D', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'D0D_CARGA', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Carga', .T. }, ; //X3_TITULO
	{ 'Carga', .T. }, ; //X3_TITSPA
	{ 'Load', .T. }, ; //X3_TITENG
	{ 'Carga', .T. }, ; //X3_DESCRIC
	{ 'Carga', .T. }, ; //X3_DESCSPA
	{ 'Load', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0D', .T. }, ; //X3_ARQUIVO
	{ '04', .T. }, ; //X3_ORDEM
	{ 'D0D_PEDIDO', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Pedido', .T. }, ; //X3_TITULO
	{ 'Pedido', .T. }, ; //X3_TITSPA
	{ 'Order', .T. }, ; //X3_TITENG
	{ 'Pedido', .T. }, ; //X3_DESCRIC
	{ 'Pedido', .T. }, ; //X3_DESCSPA
	{ 'Order', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0D', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'D0D_STATUS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Situação', .T. }, ; //X3_TITULO
	{ 'Situación', .T. }, ; //X3_TITSPA
	{ 'Status', .T. }, ; //X3_TITENG
	{ 'Situação da Distribuição', .T. }, ; //X3_DESCRIC
	{ 'Situación distribución', .T. }, ; //X3_DESCSPA
	{ 'Distribution Status', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Pendente;2=Finalizado', .T. }, ; //X3_CBOX
	{ '1=Pendiente;2=Finalizado', .T. }, ; //X3_CBOXSPA
	{ '1=Pending;2=Finalized', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0D', .T. }, ; //X3_ARQUIVO
	{ '06', .T. }, ; //X3_ORDEM
	{ 'D0D_LOCDES', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Local Dest.', .T. }, ; //X3_TITULO
	{ 'Local Dest.', .T. }, ; //X3_TITSPA
	{ 'Dest Locat', .T. }, ; //X3_TITENG
	{ 'Local Destino', .T. }, ; //X3_DESCRIC
	{ 'Local Destino', .T. }, ; //X3_DESCSPA
	{ 'Destination Location', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCPO("NNR")'	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'NNR', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '024', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0D', .T. }, ; //X3_ARQUIVO
	{ '07', .T. }, ; //X3_ORDEM
	{ 'D0D_ENDDES', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'End Dest.', .T. }, ; //X3_TITULO
	{ 'Ubic Dest.', .T. }, ; //X3_TITSPA
	{ 'Dest Address', .T. }, ; //X3_TITENG
	{ 'Endereço Destino', .T. }, ; //X3_DESCRIC
	{ 'Ubicación destino', .T. }, ; //X3_DESCSPA
	{ 'Destination Address', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SBE', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0D', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'D0D_QTDORI', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtd Origem', .T. }, ; //X3_TITULO
	{ 'Cant. Origen', .T. }, ; //X3_TITSPA
	{ 'Origin Qty', .T. }, ; //X3_TITENG
	{ 'Quantidade Origem', .T. }, ; //X3_DESCRIC
	{ 'Cantidad origen', .T. }, ; //X3_DESCSPA
	{ 'Origin Quantity', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0D', .T. }, ; //X3_ARQUIVO
	{ '09', .T. }, ; //X3_ORDEM
	{ 'D0D_QTDSEP', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtd Separada', .T. }, ; //X3_TITULO
	{ 'Cant. Separ.', .T. }, ; //X3_TITSPA
	{ 'Separ Qty', .T. }, ; //X3_TITENG
	{ 'Quantidade Separada', .T. }, ; //X3_DESCRIC
	{ 'Cantidad separada', .T. }, ; //X3_DESCSPA
	{ 'Separated Quantity', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, {	;
	{ 'D0D', .T. }, ; //X3_ARQUIVO
	{ '10', .T. }, ; //X3_ORDEM
	{ 'D0D_QTDDIS', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtd Distrib.', .T. }, ; //X3_TITULO
	{ 'Cant  Distr.', .T. }, ; //X3_TITSPA
	{ 'Distrib Qty', .T. }, ; //X3_TITENG
	{ 'Quantidade Distribuída', .T. }, ; //X3_DESCRIC
	{ 'Cantidad distribuida', .T. }, ; //X3_DESCSPA
	{ 'Distributed Quantity', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0D', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'D0D_DATA', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Data', .T. }, ; //X3_TITULO
	{ 'Fecha', .T. }, ; //X3_TITSPA
	{ 'Date', .T. }, ; //X3_TITENG
	{ 'Data de geração', .T. }, ; //X3_DESCRIC
	{ 'Fch. de generación', .T. }, ; //X3_DESCSPA
	{ 'Generation Date', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '2', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela D0E
//
aAdd( aSX3, { ;
	{ 'D0E', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'D0E_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial do Sistema', .T. }, ; //X3_DESCRIC
	{ 'Sucursal', .T. }, ; //X3_DESCSPA
	{ 'Branch of the System', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ '', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0E', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'D0E_CODDIS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Distribuição', .T. }, ; //X3_TITULO
	{ 'Distribución', .T. }, ; //X3_TITSPA
	{ 'Distribution', .T. }, ; //X3_TITENG
	{ 'Distribução da Separação', .T. }, ; //X3_DESCRIC
	{ 'Distribución separación', .T. }, ; //X3_DESCSPA
	{ 'Separation Distribution', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0E', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'D0E_CARGA', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Carga', .T. }, ; //X3_TITULO
	{ 'Carga', .T. }, ; //X3_TITSPA
	{ 'Load', .T. }, ; //X3_TITENG
	{ 'Carga', .T. }, ; //X3_DESCRIC
	{ 'Carga', .T. }, ; //X3_DESCSPA
	{ 'Load', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0E', .T. }, ; //X3_ARQUIVO
	{ '04', .T. }, ; //X3_ORDEM
	{ 'D0E_PEDIDO', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Pedido', .T. }, ; //X3_TITULO
	{ 'Pedido', .T. }, ; //X3_TITSPA
	{ 'Order', .T. }, ; //X3_TITENG
	{ 'Pedido', .T. }, ; //X3_DESCRIC
	{ 'Pedido', .T. }, ; //X3_DESCSPA
	{ 'Order', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0E', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'D0E_STATUS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Situação', .T. }, ; //X3_TITULO
	{ 'Situación', .T. }, ; //X3_TITSPA
	{ 'Status', .T. }, ; //X3_TITENG
	{ 'Situação da Distribuição', .T. }, ; //X3_DESCRIC
	{ 'Situación distribución', .T. }, ; //X3_DESCSPA
	{ 'Distributor Status', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0E', .T. }, ; //X3_ARQUIVO
	{ '06', .T. }, ; //X3_ORDEM
	{ 'D0E_LOCORI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Local Origem', .T. }, ; //X3_TITULO
	{ 'Local origen', .T. }, ; //X3_TITSPA
	{ 'Origin Locat', .T. }, ; //X3_TITENG
	{ 'Local Origem', .T. }, ; //X3_DESCRIC
	{ 'Local origen', .T. }, ; //X3_DESCSPA
	{ 'Origin Locat', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCPO("NNR")'	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'NNR', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '024', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0E', .T. }, ; //X3_ARQUIVO
	{ '07', .T. }, ; //X3_ORDEM
	{ 'D0E_ENDORI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'End Origem', .T. }, ; //X3_TITULO
	{ 'Ubic Origen', .T. }, ; //X3_TITSPA
	{ 'Orig Address', .T. }, ; //X3_TITENG
	{ 'Endereço Origem', .T. }, ; //X3_DESCRIC
	{ 'Ubicación origen', .T. }, ; //X3_DESCSPA
	{ 'Origin Address', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SBE', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0E', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'D0E_PRDORI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Prd. Origem', .T. }, ; //X3_TITULO
	{ 'Prod. Origen', .T. }, ; //X3_TITSPA
	{ 'Origin Prod', .T. }, ; //X3_TITENG
	{ 'Produto Origem', .T. }, ; //X3_DESCRIC
	{ 'Producto origen', .T. }, ; //X3_DESCSPA
	{ 'Origin Product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCPO("SB1")'	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SB1', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0E', .T. }, ; //X3_ARQUIVO
	{ '09', .T. }, ; //X3_ORDEM
	{ 'D0E_PRODUT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Produto', .T. }, ; //X3_TITULO
	{ 'Producto', .T. }, ; //X3_TITSPA
	{ 'Product', .T. }, ; //X3_TITENG
	{ 'Produto', .T. }, ; //X3_DESCRIC
	{ 'Producto', .T. }, ; //X3_DESCSPA
	{ 'Product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCPO("SB1")'	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SB1', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0E', .T. }, ; //X3_ARQUIVO
	{ '10', .T. }, ; //X3_ORDEM
	{ 'D0E_LOTECT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Lote', .T. }, ; //X3_TITULO
	{ 'Lote', .T. }, ; //X3_TITSPA
	{ 'Batch', .T. }, ; //X3_TITENG
	{ 'Lote', .T. }, ; //X3_DESCRIC
	{ 'Lote', .T. }, ; //X3_DESCSPA
	{ 'Batch', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '068', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0E', .T. }, ; //X3_ARQUIVO
	{ '11', .T. }, ; //X3_ORDEM
	{ 'D0E_NUMLOT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sub-Lote', .T. }, ; //X3_TITULO
	{ 'Sublote', .T. }, ; //X3_TITSPA
	{ 'Sub Batch', .T. }, ; //X3_TITENG
	{ 'Sub-Lote', .T. }, ; //X3_DESCRIC
	{ 'Sublote', .T. }, ; //X3_DESCSPA
	{ 'Sub Batch', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0E', .T. }, ; //X3_ARQUIVO
	{ '12', .T. }, ; //X3_ORDEM
	{ 'D0E_QTDORI', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtd Origem', .T. }, ; //X3_TITULO
	{ 'Cant.Origen', .T. }, ; //X3_TITSPA
	{ 'Orig Qty', .T. }, ; //X3_TITENG
	{ 'Quantidade Origem', .T. }, ; //X3_DESCRIC
	{ 'Cantidad origen', .T. }, ; //X3_DESCSPA
	{ 'Origin Quantity', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0E', .T. }, ; //X3_ARQUIVO
	{ '13', .T. }, ; //X3_ORDEM
	{ 'D0E_QTDSEP', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtd Separada', .T. }, ; //X3_TITULO
	{ 'Cant.Separa', .T. }, ; //X3_TITSPA
	{ 'Separ Qty', .T. }, ; //X3_TITENG
	{ 'Quantidade Separada', .T. }, ; //X3_DESCRIC
	{ 'Cantidad separada', .T. }, ; //X3_DESCSPA
	{ 'Separated Quantity', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0E', .T. }, ; //X3_ARQUIVO
	{ '14', .T. }, ; //X3_ORDEM
	{ 'D0E_QTDDIS', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtd Distrib.', .T. }, ; //X3_TITULO
	{ 'Cant.Distrib', .T. }, ; //X3_TITSPA
	{ 'Distrib Qty', .T. }, ; //X3_TITENG
	{ 'Quantidade Distribuida', .T. }, ; //X3_DESCRIC
	{ 'Cantidad distribuida', .T. }, ; //X3_DESCSPA
	{ 'Distributed Quantity', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela D01
//
aAdd( aSX3, { ;
	{ 'D01', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'D01_CODEXP', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cód. Expedic', .T. }, ; //X3_TITULO
	{ 'Cód. Expedic', .T. }, ; //X3_TITSPA
	{ 'Dispatch Cod', .T. }, ; //X3_TITENG
	{ 'Código Expedição', .T. }, ; //X3_DESCRIC
	{ 'Código expedición', .T. }, ; //X3_DESCSPA
	{ 'Dispatch Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D01', .T. }, ; //X3_ARQUIVO
	{ '09', .T. }, ; //X3_ORDEM
	{ 'D01_QTORIG', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtd. Origem', .T. }, ; //X3_TITULO
	{ 'Cant.Orig.', .T. }, ; //X3_TITSPA
	{ 'Origin Qty', .T. }, ; //X3_TITENG
	{ 'Quantidade origem', .T. }, ; //X3_DESCRIC
	{ 'Cantidad origen', .T. }, ; //X3_DESCSPA
	{ 'Origin Quantity', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D01', .T. }, ; //X3_ARQUIVO
	{ '10', .T. }, ; //X3_ORDEM
	{ 'D01_QTSEPA', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtd.Separada', .T. }, ; //X3_TITULO
	{ 'Cant.Separ.', .T. }, ; //X3_TITSPA
	{ 'Separated Qt', .T. }, ; //X3_TITENG
	{ 'Quantidade separada', .T. }, ; //X3_DESCRIC
	{ 'Cantidad separada', .T. }, ; //X3_DESCSPA
	{ 'Separated Quantity', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D01', .T. }, ; //X3_ARQUIVO
	{ '11', .T. }, ; //X3_ORDEM
	{ 'D01_QTCONF', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtd.Confer.', .T. }, ; //X3_TITULO
	{ 'Cant.Verif.', .T. }, ; //X3_TITSPA
	{ 'Checked Qty', .T. }, ; //X3_TITENG
	{ 'Quantidade embalada', .T. }, ; //X3_DESCRIC
	{ 'Cantidad verificada', .T. }, ; //X3_DESCSPA
	{ 'Checked Quantity', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D01', .T. }, ; //X3_ARQUIVO
	{ '12', .T. }, ; //X3_ORDEM
	{ 'D01_LIBPED', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Lib. Pedido', .T. }, ; //X3_TITULO
	{ 'Lib. Pedido', .T. }, ; //X3_TITSPA
	{ 'Ord. Release', .T. }, ; //X3_TITENG
	{ 'Liberação de Pedido', .T. }, ; //X3_DESCRIC
	{ 'Liberación de Pedido', .T. }, ; //X3_DESCSPA
	{ 'Order Release', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("123456")', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Tarefa Separação;2=Tarefa Conferência;3=Conferência Expedição;4=Liberação Manual;5=Romaneio Embarque;6=Montagem Volume', .T. }, ; //X3_CBOX
	{ '1=Tarea separacion;2=Tarea verificacion;3=Verificacion expedicion;4=Liberacion manual', .T. }, ; //X3_CBOXSPA
	{ '1=Sep Task;;2=Verif Task;3=Dispatch Verif;4=Manual Release', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ '', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ 'N', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D01', .T. }, ; //X3_ARQUIVO
	{ '12', .T. }, ; //X3_ORDEM
	{ 'D01_LIBEST', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'Lib. Estorno', .T. }, ; //X3_TITULO
	{ 'Lib. Revers', .T. }, ; //X3_TITSPA
	{ 'Rel Rev', .T. }, ; //X3_TITENG
	{ 'Libera Estorno', .T. }, ; //X3_DESCRIC
	{ 'Libera reversión', .T. }, ; //X3_DESCSPA
	{ 'Release Reversal', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '1=Sí;2=No', .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela D02
//
aAdd( aSX3, { ;
	{ 'D02', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'D02_CODEXP', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cód. Expediç', .T. }, ; //X3_TITULO
	{ 'Cód. Expedic', .T. }, ; //X3_TITSPA
	{ 'Dispatch Cd', .T. }, ; //X3_TITENG
	{ 'Código Expedição', .T. }, ; //X3_DESCRIC
	{ 'Código expedición', .T. }, ; //X3_DESCSPA
	{ 'Dispatch Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D02', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'D02_PRDORI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Prd. Origem', .T. }, ; //X3_TITULO
	{ 'Prod. Orig.', .T. }, ; //X3_TITSPA
	{ 'Origin Prd', .T. }, ; //X3_TITENG
	{ 'Produto Origem', .T. }, ; //X3_DESCRIC
	{ 'Producto origen', .T. }, ; //X3_DESCSPA
	{ 'Origin Product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCPO("SB1")'	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SB1', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D02', .T. }, ; //X3_ARQUIVO
	{ '14', .T. }, ; //X3_ORDEM
	{ 'D02_QTORIG', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtd. Origem', .T. }, ; //X3_TITULO
	{ 'Cant.Orig.', .T. }, ; //X3_TITSPA
	{ 'Origin Qty', .T. }, ; //X3_TITENG
	{ 'Quantidade origem', .T. }, ; //X3_DESCRIC
	{ 'Cantidad origen', .T. }, ; //X3_DESCSPA
	{ 'Origin Quantity', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela D03
//
aAdd( aSX3, { ;
	{ 'D03', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'D03_CODEXP', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cód. Expediç', .T. }, ; //X3_TITULO
	{ 'Cod. Expedic', .T. }, ; //X3_TITSPA
	{ 'Dispatch Cd', .T. }, ; //X3_TITENG
	{ 'Código Expedição', .T. }, ; //X3_DESCRIC
	{ 'Código expedición', .T. }, ; //X3_DESCSPA
	{ 'Dispatch Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D03', .T. }, ; //X3_ARQUIVO
	{ '06', .T. }, ; //X3_ORDEM
	{ 'D03_DTINI', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Dt.Início', .T. }, ; //X3_TITULO
	{ 'Fch. Inic.', .T. }, ; //X3_TITSPA
	{ 'Start Date', .T. }, ; //X3_TITENG
	{ 'Data Início Conf.', .T. }, ; //X3_DESCRIC
	{ 'Fecha Inic. Verif.', .T. }, ; //X3_DESCSPA
	{ 'Checked Start Date', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D03', .T. }, ; //X3_ARQUIVO
	{ '07', .T. }, ; //X3_ORDEM
	{ 'D03_HRINI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Hora Início', .T. }, ; //X3_TITULO
	{ 'Hora inicial', .T. }, ; //X3_TITSPA
	{ 'Start Time', .T. }, ; //X3_TITENG
	{ 'Hora Início Conf.', .T. }, ; //X3_DESCRIC
	{ 'Hora Inic. Verif.', .T. }, ; //X3_DESCSPA
	{ 'Checked Start Time', .T. }, ; //X3_DESCENG
	{ '99:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D03', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'D03_DTFIM', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Dt.Fim', .T. }, ; //X3_TITULO
	{ 'Fch.Final', .T. }, ; //X3_TITSPA
	{ 'End Date', .T. }, ; //X3_TITENG
	{ 'Data Fim', .T. }, ; //X3_DESCRIC
	{ 'Fecha final', .T. }, ; //X3_DESCSPA
	{ 'End Date', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D03', .T. }, ; //X3_ARQUIVO
	{ '09', .T. }, ; //X3_ORDEM
	{ 'D03_HRFIM', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Hora Fim', .T. }, ; //X3_TITULO
	{ 'Hora final', .T. }, ; //X3_TITSPA
	{ 'End Time', .T. }, ; //X3_TITENG
	{ 'Hora Fim Conf.', .T. }, ; //X3_DESCRIC
	{ 'Hora Fin. Verif.', .T. }, ; //X3_DESCSPA
	{ 'Checked End Time', .T. }, ; //X3_DESCENG
	{ '99:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela D04
//
aAdd( aSX3, { ;
	{ 'D04', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'D04_CODEXP', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cód. Expediç', .T. }, ; //X3_TITULO
	{ 'Cód. Expedic', .T. }, ; //X3_TITSPA
	{ 'Dispatch Cod', .T. }, ; //X3_TITENG
	{ 'Código Expedição', .T. }, ; //X3_DESCRIC
	{ 'Código de expedición', .T. }, ; //X3_DESCSPA
	{ 'Dispatch Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D04', .T. }, ; //X3_ARQUIVO
	{ '07', .T. }, ; //X3_ORDEM
	{ 'D04_PRDORI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Prd. Origem', .T. }, ; //X3_TITULO
	{ 'Prod. Origen', .T. }, ; //X3_TITSPA
	{ 'Origin Prod', .T. }, ; //X3_TITENG
	{ 'Produto Origem', .T. }, ; //X3_DESCRIC
	{ 'Producto origen', .T. }, ; //X3_DESCSPA
	{ 'Origin Product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCPO("SB1")'	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SB1', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D04', .T. }, ; //X3_ARQUIVO
	{ '15', .T. }, ; //X3_ORDEM
	{ 'D04_ITEM', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Item', .T. }, ; //X3_TITULO
	{ 'Item', .T. }, ; //X3_TITSPA
	{ 'Item', .T. }, ; //X3_TITENG
	{ 'Item do Pedido Liberado', .T. }, ; //X3_DESCRIC
	{ 'Ítem del pedido liberado', .T. }, ; //X3_DESCSPA
	{ 'Released Order Item', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D04', .T. }, ; //X3_ARQUIVO
	{ '16', .T. }, ; //X3_ORDEM
	{ 'D04_SEQUEN', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sequência', .T. }, ; //X3_TITULO
	{ 'Secuencia', .T. }, ; //X3_TITSPA
	{ 'Sequence', .T. }, ; //X3_TITENG
	{ 'Sequência', .T. }, ; //X3_DESCRIC
	{ 'Secuencia', .T. }, ; //X3_DESCSPA
	{ 'Sequence', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D04', .T. }, ; //X3_ARQUIVO
	{ '17', .T. }, ; //X3_ORDEM
	{ 'D04_DTINI', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Dt.Início', .T. }, ; //X3_TITULO
	{ 'Fch.Inicial', .T. }, ; //X3_TITSPA
	{ 'Start Date', .T. }, ; //X3_TITENG
	{ 'Data Início Conf.', .T. }, ; //X3_DESCRIC
	{ 'Fch. Inic. Verif.', .T. }, ; //X3_DESCSPA
	{ 'Checked Start Date', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D04', .T. }, ; //X3_ARQUIVO
	{ '18', .T. }, ; //X3_ORDEM
	{ 'D04_HRINI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Hora Inicio', .T. }, ; //X3_TITULO
	{ 'Hora inicial', .T. }, ; //X3_TITSPA
	{ 'Start Time', .T. }, ; //X3_TITENG
	{ 'Hora Inicio Conf.', .T. }, ; //X3_DESCRIC
	{ 'Hora Inic. Verif.', .T. }, ; //X3_DESCSPA
	{ 'Checked Start Time', .T. }, ; //X3_DESCENG
	{ '99:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D04', .T. }, ; //X3_ARQUIVO
	{ '19', .T. }, ; //X3_ORDEM
	{ 'D04_DTFIM', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Dt.Fim', .T. }, ; //X3_TITULO
	{ 'Fch.Final', .T. }, ; //X3_TITSPA
	{ 'End Date', .T. }, ; //X3_TITENG
	{ 'Data Fim Conf.', .T. }, ; //X3_DESCRIC
	{ 'Fecha Fin. Verif.', .T. }, ; //X3_DESCSPA
	{ 'Checked End Date', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D04', .T. }, ; //X3_ARQUIVO
	{ '20', .T. }, ; //X3_ORDEM
	{ 'D04_HRFIM', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Hora Fim', .T. }, ; //X3_TITULO
	{ 'Hora final', .T. }, ; //X3_TITSPA
	{ 'End Time', .T. }, ; //X3_TITENG
	{ 'Hora Fim Conf.', .T. }, ; //X3_DESCRIC
	{ 'Hora Fin. Verif.', .T. }, ; //X3_DESCSPA
	{ 'Checked End Time', .T. }, ; //X3_DESCENG
	{ '99:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D04', .T. }, ; //X3_ARQUIVO
	{ '21', .T. }, ; //X3_ORDEM
	{ 'D04_TPCONF', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 9	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Tempo Confer', .T. }, ; //X3_TITULO
	{ 'Tiempo Verif', .T. }, ; //X3_TITSPA
	{ 'Check Time', .T. }, ; //X3_TITENG
	{ 'Tempo Conferência', .T. }, ; //X3_DESCRIC
	{ 'Tiempo verificación', .T. }, ; //X3_DESCSPA
	{ 'Checked Time', .T. }, ; //X3_DESCENG
	{ '999:99:99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'CalcTmpMov(D04->D04_DTINI, D04->D04_DTFIM, D04->D04_HRINI, D04->D04_HRFIM,3)', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'CalcTmpMov(D04->D04_DTINI, D04->D04_DTFIM, D04->D04_HRINI, D04->D04_HRFIM,3)', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela DAK
//
aAdd( aSX3, { ;
	{ 'DAK', .T. }, ; //X3_ARQUIVO
	{ '25', .T. }, ; //X3_ORDEM
	{ 'DAK_BLWMS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Liberado WMS', .T. }, ; //X3_TITULO
	{ 'Autoriz. WMS', .T. }, ; //X3_TITSPA
	{ 'WMS Released', .T. }, ; //X3_TITENG
	{ 'Liberação do WMS', .T. }, ; //X3_DESCRIC
	{ 'Liberacion de WMS', .T. }, ; //X3_DESCSPA
	{ 'WMS Release', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(140) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(137) + Chr(176) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(162) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ '', .T. }, ; //X3_PROPRI
	{ '', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela D0G
//
aAdd( aSX3, { ;
	{ 'D0G', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'D0G_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial do Sistema', .T. }, ; //X3_DESCRIC
	{ 'Sucursal', .T. }, ; //X3_DESCSPA
	{ 'Branch of the System', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ '', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0G', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'D0G_LOCAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Armazém', .T. }, ; //X3_TITULO
	{ 'Almacén', .T. }, ; //X3_TITSPA
	{ 'Warehouse', .T. }, ; //X3_TITENG
	{ 'Código do armazém', .T. }, ; //X3_DESCRIC
	{ 'Código almacén', .T. }, ; //X3_DESCSPA
	{ 'Warehouse Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCPO("NNR")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'NNR', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '024', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0G', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'D0G_PRODUT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Produto', .T. }, ; //X3_TITULO
	{ 'Producto', .T. }, ; //X3_TITSPA
	{ 'Product', .T. }, ; //X3_TITENG
	{ 'Código do produto', .T. }, ; //X3_DESCRIC
	{ 'Código producto', .T. }, ; //X3_DESCSPA
	{ 'Product code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'ExistCPO("SB1")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SB1', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0G', .T. }, ; //X3_ARQUIVO
	{ '04', .T. }, ; //X3_ORDEM
	{ 'D0G_LOTECT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Lote', .T. }, ; //X3_TITULO
	{ 'Lote', .T. }, ; //X3_TITSPA
	{ 'Batch', .T. }, ; //X3_TITENG
	{ 'Código lote', .T. }, ; //X3_DESCRIC
	{ 'Código lote', .T. }, ; //X3_DESCSPA
	{ 'Batch Code', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '068', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0G', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'D0G_NUMLOT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sub-Lote', .T. }, ; //X3_TITULO
	{ 'Sublote', .T. }, ; //X3_TITSPA
	{ 'Sub-Batch', .T. }, ; //X3_TITENG
	{ 'Código do sub-lote', .T. }, ; //X3_DESCRIC
	{ 'Código sublote', .T. }, ; //X3_DESCSPA
	{ 'Sub Batch Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0G', .T. }, ; //X3_ARQUIVO
	{ '06', .T. }, ; //X3_ORDEM
	{ 'D0G_NUMSER', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 20, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Num. Série', .T. }, ; //X3_TITULO
	{ 'Nº Serie', .T. }, ; //X3_TITSPA
	{ 'Series No.', .T. }, ; //X3_TITENG
	{ 'Número de série.', .T. }, ; //X3_DESCRIC
	{ 'Número de serie', .T. }, ; //X3_DESCSPA
	{ 'Series Number', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0G', .T. }, ; //X3_ARQUIVO
	{ '07', .T. }, ; //X3_ORDEM
	{ 'D0G_QTDORI', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtd Original', .T. }, ; //X3_TITULO
	{ 'Cant Origin', .T. }, ; //X3_TITSPA
	{ 'Original Qty', .T. }, ; //X3_TITENG
	{ 'Qtd original a distribuir', .T. }, ; //X3_DESCRIC
	{ 'Cant. Orig. Distribuir', .T. }, ; //X3_DESCSPA
	{ 'Qty Orig to Distrib', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0G', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'D0G_QTORI2', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtd Ori 2aUM', .T. }, ; //X3_TITULO
	{ 'Can Ori 2aUM', .T. }, ; //X3_TITSPA
	{ 'Orig Qty 2UM', .T. }, ; //X3_TITENG
	{ 'Qtd original 2a UM', .T. }, ; //X3_DESCRIC
	{ 'Cant. Orig. 2a UM', .T. }, ; //X3_DESCSPA
	{ 'Orig Qty 2UM', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0G', .T. }, ; //X3_ARQUIVO
	{ '09', .T. }, ; //X3_ORDEM
	{ 'D0G_SALDO', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Saldo', .T. }, ; //X3_TITULO
	{ 'Saldo', .T. }, ; //X3_TITSPA
	{ 'Balance', .T. }, ; //X3_TITENG
	{ 'Saldo a Distribuir', .T. }, ; //X3_DESCRIC
	{ 'Saldo por distribuir', .T. }, ; //X3_DESCSPA
	{ 'Balance to Distribute', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0G', .T. }, ; //X3_ARQUIVO
	{ '10', .T. }, ; //X3_ORDEM
	{ 'D0G_QTSEUM', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Saldo 2a UM', .T. }, ; //X3_TITULO
	{ 'Saldo 2a UM', .T. }, ; //X3_TITSPA
	{ 'Bal 2UM', .T. }, ; //X3_TITENG
	{ 'Saldo a Distribuir 2a UM', .T. }, ; //X3_DESCRIC
	{ 'Saldo distribuir 2a UM', .T. }, ; //X3_DESCSPA
	{ 'Balance to Distr 2UM', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0G', .T. }, ; //X3_ARQUIVO
	{ '11', .T. }, ; //X3_ORDEM
	{ 'D0G_DOC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 9	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Documento', .T. }, ; //X3_TITULO
	{ 'Documento', .T. }, ; //X3_TITSPA
	{ 'Document', .T. }, ; //X3_TITENG
	{ 'Documento', .T. }, ; //X3_DESCRIC
	{ 'Documento', .T. }, ; //X3_DESCSPA
	{ 'Document', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '018', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0G', .T. }, ; //X3_ARQUIVO
	{ '12', .T. }, ; //X3_ORDEM
	{ 'D0G_SERIE', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Série', .T. }, ; //X3_TITULO
	{ 'Serie', .T. }, ; //X3_TITSPA
	{ 'Series', .T. }, ; //X3_TITENG
	{ 'Série', .T. }, ; //X3_DESCRIC
	{ 'Serie', .T. }, ; //X3_DESCSPA
	{ 'Series', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0G', .T. }, ; //X3_ARQUIVO
	{ '13', .T. }, ; //X3_ORDEM
	{ 'D0G_CLIFOR', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cód Cli/Forn', .T. }, ; //X3_TITULO
	{ 'Cód Cli/Prov', .T. }, ; //X3_TITSPA
	{ 'Cust/Supp Cd', .T. }, ; //X3_TITENG
	{ 'Código Cliente/Fornecedor', .T. }, ; //X3_DESCRIC
	{ 'Código Cliente/Proveedor', .T. }, ; //X3_DESCSPA
	{ 'Cust/Supplier Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '001', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0G', .T. }, ; //X3_ARQUIVO
	{ '14', .T. }, ; //X3_ORDEM
	{ 'D0G_LOJA', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Loja', .T. }, ; //X3_TITULO
	{ 'Tienda', .T. }, ; //X3_TITSPA
	{ 'Batch', .T. }, ; //X3_TITENG
	{ 'Loja Cliente/Fornecedor', .T. }, ; //X3_DESCRIC
	{ 'Tienda Cliente/Proveedor', .T. }, ; //X3_DESCSPA
	{ 'Cust/Supplier Store', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '002', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0G', .T. }, ; //X3_ARQUIVO
	{ '15', .T. }, ; //X3_ORDEM
	{ 'D0G_ORIGEM', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Origem Mov', .T. }, ; //X3_TITULO
	{ 'Origen Mov', .T. }, ; //X3_TITSPA
	{ 'Trans Orig', .T. }, ; //X3_TITENG
	{ 'Origem Movimento', .T. }, ; //X3_DESCRIC
	{ 'Origen movimiento', .T. }, ; //X3_DESCSPA
	{ 'Trans Origin', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0G', .T. }, ; //X3_ARQUIVO
	{ '16', .T. }, ; //X3_ORDEM
	{ 'D0G_NUMSEQ', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sequencial', .T. }, ; //X3_TITULO
	{ 'Secuencial', .T. }, ; //X3_TITSPA
	{ 'Sequence', .T. }, ; //X3_TITENG
	{ 'Numeração Sequencial', .T. }, ; //X3_DESCRIC
	{ 'Numeración secuencial', .T. }, ; //X3_DESCSPA
	{ 'Sequence Number', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D0G', .T. }, ; //X3_ARQUIVO
	{ '17', .T. }, ; //X3_ORDEM
	{ 'D0G_IDDCF', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Id OS DCF', .T. }, ; //X3_TITULO
	{ 'Id OS DCF', .T. }, ; //X3_TITSPA
	{ 'Id SO DCF', .T. }, ; //X3_TITENG
	{ 'ID Ordem de Serviço DCF', .T. }, ; //X3_DESCRIC
	{ 'ID Orden de servicio DCF', .T. }, ; //X3_DESCSPA
	{ 'DCF Serv Order ID', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// DH1 - Esp Mov. Int . Estoque x Wms
//
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '01', .T. }, ; //X3_ORDEM
	{ 'DH1_FILIAL', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Filial', .T. }, ; //X3_TITULO
	{ 'Sucursal', .T. }, ; //X3_TITSPA
	{ 'Branch', .T. }, ; //X3_TITENG
	{ 'Filial do Sistema', .T. }, ; //X3_DESCRIC
	{ 'Sucursal del Sistema', .T. }, ; //X3_DESCSPA
	{ 'System Branch', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '033', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '02', .T. }, ; //X3_ORDEM
	{ 'DH1_DOC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 9	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Documento   ', .T. }, ; //X3_TITULO
	{ 'Documento   ', .T. }, ; //X3_TITSPA
	{ 'Documento   ', .T. }, ; //X3_TITENG
	{ 'Numero do Documento      ', .T. }, ; //X3_DESCRIC
	{ 'Numero do Documento      ', .T. }, ; //X3_DESCSPA
	{ 'Numero do Documento      ', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '018', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'DH1_EMISAO', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Dt Emissão', .T. }, ; //X3_TITULO
	{ 'Dt Emissão', .T. }, ; //X3_TITSPA
	{ 'Dt Emissão', .T. }, ; //X3_TITENG
	{ 'Data de Emissão', .T. }, ; //X3_DESCRIC
	{ 'Data de Emissão', .T. }, ; //X3_DESCSPA
	{ 'Data de Emissão', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '04', .T. }, ; //X3_ORDEM
	{ 'DH1_SERVIC   ', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cod.Servico    ', .T. }, ; //X3_TITULO
	{ 'Cod.Servico    ', .T. }, ; //X3_TITSPA
	{ 'Cod.Servico    ', .T. }, ; //X3_TITENG
	{ 'Codigo do Serviço        ', .T. }, ; //X3_DESCRIC
	{ 'Codigo do Serviço        ', .T. }, ; //X3_DESCSPA
	{ 'Codigo do Serviço        ', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '012', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'DH1_TM    ', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Tp Movimento', .T. }, ; //X3_TITULO
	{ 'Tp Movimento', .T. }, ; //X3_TITSPA
	{ 'Tp Movimento', .T. }, ; //X3_TITENG
	{ 'Tipo do Movimento', .T. }, ; //X3_DESCRIC
	{ 'Tipo do Movimento', .T. }, ; //X3_DESCSPA
	{ 'Tipo do Movimento', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '06', .T. }, ; //X3_ORDEM
	{ 'DH1_LOCAL ', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Armazém', .T. }, ; //X3_TITULO
	{ 'Armazém', .T. }, ; //X3_TITSPA
	{ 'Armazém', .T. }, ; //X3_TITENG
	{ 'Código do Armazém', .T. }, ; //X3_DESCRIC
	{ 'Código do Armazém', .T. }, ; //X3_DESCSPA
	{ 'Código do Armazém', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '024', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '07', .T. }, ; //X3_ORDEM
	{ 'DH1_PRODUT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Produto', .T. }, ; //X3_TITULO
	{ 'Produto', .T. }, ; //X3_TITSPA
	{ 'Produto', .T. }, ; //X3_TITENG
	{ 'Código do Produto', .T. }, ; //X3_DESCRIC
	{ 'Código do Produto', .T. }, ; //X3_DESCSPA
	{ 'Código do Produto', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '030', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'DH1_LOTECT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Lote', .T. }, ; //X3_TITULO
	{ 'Lote', .T. }, ; //X3_TITSPA
	{ 'Lote', .T. }, ; //X3_TITENG
	{ 'Lote', .T. }, ; //X3_DESCRIC
	{ 'Lote', .T. }, ; //X3_DESCSPA
	{ 'Lote', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '09', .T. }, ; //X3_ORDEM
	{ 'DH1_LOCALI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Endereço', .T. }, ; //X3_TITULO
	{ 'Endereço', .T. }, ; //X3_TITSPA
	{ 'Endereço', .T. }, ; //X3_TITENG
	{ 'Endereço', .T. }, ; //X3_DESCRIC
	{ 'Endereço', .T. }, ; //X3_DESCSPA
	{ 'Endereço', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '10', .T. }, ; //X3_ORDEM
	{ 'DH1_QUANT ', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Quantidade  ', .T. }, ; //X3_TITULO
	{ 'Quantidade  ', .T. }, ; //X3_TITSPA
	{ 'Quantidade  ', .T. }, ; //X3_TITENG
	{ 'Quantidade do Movimento  ', .T. }, ; //X3_DESCRIC
	{ 'Quantidade do Movimento  ', .T. }, ; //X3_DESCSPA
	{ 'Quantidade do Movimento  ', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '11', .T. }, ; //X3_ORDEM
	{ 'DH1_QTSEGU', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qtd 2 Uni   ', .T. }, ; //X3_TITULO
	{ 'Qtd 2 Uni   ', .T. }, ; //X3_TITSPA
	{ 'Qtd 2 Uni   ', .T. }, ; //X3_TITENG
	{ 'Quantidade na Segunda Uni', .T. }, ; //X3_DESCRIC
	{ 'Quantidade na Segunda Uni', .T. }, ; //X3_DESCSPA
	{ 'Quantidade na Segunda Uni', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '12', .T. }, ; //X3_ORDEM
	{ 'DH1_OP', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 13, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Ord Producao    ', .T. }, ; //X3_TITULO
	{ 'Ord Producao    ', .T. }, ; //X3_TITSPA
	{ 'Ord Producao    ', .T. }, ; //X3_TITENG
	{ 'Ordem de Producao        ', .T. }, ; //X3_DESCRIC
	{ 'Ordem de Producao        ', .T. }, ; //X3_DESCSPA
	{ 'Ordem de Producao        ', .T. }, ; //X3_DESCENG
	{ '@9', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '13', .T. }, ; //X3_ORDEM
	{ 'DH1_NUMSA', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Nr.S.A.     ', .T. }, ; //X3_TITULO
	{ 'Nr.S.A.     ', .T. }, ; //X3_TITSPA
	{ 'Nr.S.A.     ', .T. }, ; //X3_TITENG
	{ 'Numero da Solic.ao Armaz.', .T. }, ; //X3_DESCRIC
	{ 'Numero da Solic.ao Armaz.', .T. }, ; //X3_DESCSPA
	{ 'Numero da Solic.ao Armaz.', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '14', .T. }, ; //X3_ORDEM
	{ 'DH1_ITEMSA', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Item S.A.   ', .T. }, ; //X3_TITULO
	{ 'Item S.A.   ', .T. }, ; //X3_TITSPA
	{ 'Item S.A.   ', .T. }, ; //X3_TITENG
	{ 'Item da Solict.ao Armaz. ', .T. }, ; //X3_DESCRIC
	{ 'Item da Solict.ao Armaz. ', .T. }, ; //X3_DESCSPA
	{ 'Item da Solict.ao Armaz. ', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '15', .T. }, ; //X3_ORDEM
	{ 'DH1_NUMLOT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sub-Lote', .T. }, ; //X3_TITULO
	{ 'Sub-Lote', .T. }, ; //X3_TITSPA
	{ 'Sub-Lote', .T. }, ; //X3_TITENG
	{ 'Sub-Lote', .T. }, ; //X3_DESCRIC
	{ 'Sub-Lote', .T. }, ; //X3_DESCSPA
	{ 'Sub-Lote', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '16', .T. }, ; //X3_ORDEM
	{ 'DH1_NUMSER', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 20, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Num de Serie', .T. }, ; //X3_TITULO
	{ 'Num de Serie', .T. }, ; //X3_TITSPA
	{ 'Num de Serie', .T. }, ; //X3_TITENG
	{ 'Num de Serie', .T. }, ; //X3_DESCRIC
	{ 'Num de Serie', .T. }, ; //X3_DESCSPA
	{ 'Num de Serie', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '17', .T. }, ; //X3_ORDEM
	{ 'DH1_DTVALI', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Valid. Lote', .T. }, ; //X3_TITULO
	{ 'Valid. Lote', .T. }, ; //X3_TITSPA
	{ 'Valid. Lote', .T. }, ; //X3_TITENG
	{ 'Validade do lote', .T. }, ; //X3_DESCRIC
	{ 'Validade do lote', .T. }, ; //X3_DESCSPA
	{ 'Validade do lote', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '18', .T. }, ; //X3_ORDEM
	{ 'DH1_ROTINA', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 30, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Rotina    ', .T. }, ; //X3_TITULO
	{ 'Rotina    ', .T. }, ; //X3_TITSPA
	{ 'Rotina    ', .T. }, ; //X3_TITENG
	{ 'Rotina Geradora', .T. }, ; //X3_DESCRIC
	{ 'Rotina Geradora', .T. }, ; //X3_DESCSPA
	{ 'Rotina Geradora', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '19', .T. }, ; //X3_ORDEM
	{ 'DH1_TRT   ', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 2	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sequencia   ', .T. }, ; //X3_TITULO
	{ 'Sequencia   ', .T. }, ; //X3_TITSPA
	{ 'Sequencia   ', .T. }, ; //X3_TITENG
	{ 'Sequencia da Estrutura   ', .T. }, ; //X3_DESCRIC
	{ 'Sequencia da Estrutura   ', .T. }, ; //X3_DESCSPA
	{ 'Sequencia da Estrutura   ', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '20', .T. }, ; //X3_ORDEM
	{ 'DH1_PROJPM   ', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cod.Projeto    ', .T. }, ; //X3_TITULO
	{ 'Cod.Projeto    ', .T. }, ; //X3_TITSPA
	{ 'Cod.Projeto    ', .T. }, ; //X3_TITENG
	{ 'Codigo do Projeto        ', .T. }, ; //X3_DESCRIC
	{ 'Codigo do Projeto        ', .T. }, ; //X3_DESCSPA
	{ 'Codigo do Projeto        ', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '097', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '21', .T. }, ; //X3_ORDEM
	{ 'DH1_TASKPM   ', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 12, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cod. Tarefa    ', .T. }, ; //X3_TITULO
	{ 'Cod. Tarefa    ', .T. }, ; //X3_TITSPA
	{ 'Cod. Tarefa    ', .T. }, ; //X3_TITENG
	{ 'Codigo da Tarefa         ', .T. }, ; //X3_DESCRIC
	{ 'Codigo da Tarefa         ', .T. }, ; //X3_DESCSPA
	{ 'Codigo da Tarefa         ', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '014', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '22', .T. }, ; //X3_ORDEM
	{ 'DH1_CLVL     ', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 9	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Classe Valor   ', .T. }, ; //X3_TITULO
	{ 'Classe Valor   ', .T. }, ; //X3_TITSPA
	{ 'Classe Valor   ', .T. }, ; //X3_TITENG
	{ 'Classe Valor Contabil    ', .T. }, ; //X3_DESCRIC
	{ 'Classe Valor Contabil    ', .T. }, ; //X3_DESCSPA
	{ 'Classe Valor Contabil    ', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '006', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '23', .T. }, ; //X3_ORDEM
	{ 'DH1_CC   ', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 9	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Centro Custo   ', .T. }, ; //X3_TITULO
	{ 'Centro Custo   ', .T. }, ; //X3_TITSPA
	{ 'Centro Custo   ', .T. }, ; //X3_TITENG
	{ 'Centro de Custo          ', .T. }, ; //X3_DESCRIC
	{ 'Centro de Custo          ', .T. }, ; //X3_DESCSPA
	{ 'Centro de Custo          ', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '004', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '24', .T. }, ; //X3_ORDEM
	{ 'DH1_CONTA ', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 20, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'C Contabil     ', .T. }, ; //X3_TITULO
	{ 'C Contabil     ', .T. }, ; //X3_TITSPA
	{ 'C Contabil     ', .T. }, ; //X3_TITENG
	{ 'Conta Contabil           ', .T. }, ; //X3_DESCRIC
	{ 'Conta Contabil           ', .T. }, ; //X3_DESCSPA
	{ 'Conta Contabil           ', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '003', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '25', .T. }, ; //X3_ORDEM
	{ 'DH1_ITEMCT', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 9	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Item Contab    ', .T. }, ; //X3_TITULO
	{ 'Item Contab    ', .T. }, ; //X3_TITSPA
	{ 'Item Contab    ', .T. }, ; //X3_TITENG
	{ 'Item Contabil            ', .T. }, ; //X3_DESCRIC
	{ 'Item Contabil            ', .T. }, ; //X3_DESCSPA
	{ 'Item Contabil            ', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '005', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '26', .T. }, ; //X3_ORDEM
	{ 'DH1_STATUS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Status    ', .T. }, ; //X3_TITULO
	{ 'Status    ', .T. }, ; //X3_TITSPA
	{ 'Status    ', .T. }, ; //X3_TITENG
	{ 'Status de Controle Intern', .T. }, ; //X3_DESCRIC
	{ 'Status de Controle Intern', .T. }, ; //X3_DESCSPA
	{ 'Status de Controle Intern', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '27', .T. }, ; //X3_ORDEM
	{ 'DH1_NUMSEQ', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sequencial', .T. }, ; //X3_TITULO
	{ 'Sequencial', .T. }, ; //X3_TITSPA
	{ 'Sequencial', .T. }, ; //X3_TITENG
	{ 'Número Sequencial', .T. }, ; //X3_DESCRIC
	{ 'Número Sequencial', .T. }, ; //X3_DESCSPA
	{ 'Número Sequencial', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '28', .T. }, ; //X3_ORDEM
	{ 'DH1_IDDCF', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'ID DCF    ', .T. }, ; //X3_TITULO
	{ 'ID DCF    ', .T. }, ; //X3_TITSPA
	{ 'ID DCF    ', .T. }, ; //X3_TITENG
	{ 'Indentificador DCF', .T. }, ; //X3_DESCRIC
	{ 'Indentificador DCF', .T. }, ; //X3_DESCSPA
	{ 'Indentificador DCF', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DH1', .T. }, ; //X3_ARQUIVO
	{ '29', .T. }, ; //X3_ORDEM
	{ 'DH1_CF', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Tipo RE/DE', .T. }, ; //X3_TITULO
	{ 'Tipo RE/DE', .T. }, ; //X3_TITSPA
	{ 'Tipo RE/DE', .T. }, ; //X3_TITENG
	{ 'Tipo de RE DE', .T. }, ; //X3_DESCRIC
	{ 'Tipo de RE DE', .T. }, ; //X3_DESCSPA
	{ 'Tipo de RE DE', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela SBE
//
aAdd( aSX3, { ;
	{ 'SBE', .T. }, ; //X3_ARQUIVO
	{ '12', .T. }, ; //X3_ORDEM
	{ 'BE_STATUS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Status', .T. }, ; //X3_TITULO
	{ 'Status', .T. }, ; //X3_TITSPA
	{ 'Status', .T. }, ; //X3_TITENG
	{ 'Status', .T. }, ; //X3_DESCRIC
	{ 'Estatus', .T. }, ; //X3_DESCSPA
	{ 'Status', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("123456")' , .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"1"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(154) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Desocupado;2=Ocupado;3=Bloqueado;4=Bloqueio Entrada;5=Bloqueio Saída;6=Bloqueio Inventário', .T. }, ; //X3_CBOX
	{ '1=Desocupado;2=Ocupado;3=Bloqueado', .T. }, ; //X3_CBOXSPA
	{ '1=Not Busy;2=Busy;3=Locked', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '3', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SBE', .T. }, ; //X3_ARQUIVO
	{ '23', .T. }, ; //X3_ORDEM
	{ 'BE_VALNV1', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 20, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Vl. Niv1', .T. }, ; //X3_TITULO
	{ 'Val. Niv 1', .T. }, ; //X3_TITSPA
	{ 'Level 1 Val.', .T. }, ; //X3_TITENG
	{ 'Valor Nível 1', .T. }, ; //X3_DESCRIC
	{ 'Valor nivel 1', .T. }, ; //X3_DESCSPA
	{ 'Level 1 Value', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999,999,999', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(154) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '3', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SBE', .T. }, ; //X3_ARQUIVO
	{ '24', .T. }, ; //X3_ORDEM
	{ 'BE_VALNV2', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 20, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Vl. Niv 2', .T. }, ; //X3_TITULO
	{ 'Val. Niv 2', .T. }, ; //X3_TITSPA
	{ 'Level 2 Val.', .T. }, ; //X3_TITENG
	{ 'Valor Nível 2', .T. }, ; //X3_DESCRIC
	{ 'Valor nivel 2', .T. }, ; //X3_DESCSPA
	{ 'Level 2 Value', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999,999,999', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(154) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '3', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SBE', .T. }, ; //X3_ARQUIVO
	{ '25', .T. }, ; //X3_ORDEM
	{ 'BE_VALNV3', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 20, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Vl. Niv 3', .T. }, ; //X3_TITULO
	{ 'Val. Niv 3', .T. }, ; //X3_TITSPA
	{ 'Level 3 Val.', .T. }, ; //X3_TITENG
	{ 'Valor Nível 3', .T. }, ; //X3_DESCRIC
	{ 'Valor nivel 3', .T. }, ; //X3_DESCSPA
	{ 'Level 3 Value', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999,999,999', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(154) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '3', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SBE', .T. }, ; //X3_ARQUIVO
	{ '26', .T. }, ; //X3_ORDEM
	{ 'BE_VALNV4', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 20, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Vl. Niv 4', .T. }, ; //X3_TITULO
	{ 'Val. Niv 4', .T. }, ; //X3_TITSPA
	{ 'Level 4 Val.', .T. }, ; //X3_TITENG
	{ 'Valor Nível 4', .T. }, ; //X3_DESCRIC
	{ 'Valor nivel 4', .T. }, ; //X3_DESCSPA
	{ 'Level 4 Value', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999,999,999', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(154) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '3', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SBE', .T. }, ; //X3_ARQUIVO
	{ '27', .T. }, ; //X3_ORDEM
	{ 'BE_VALNV5', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 20, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Vl. Niv 5', .T. }, ; //X3_TITULO
	{ 'Val. Niv 5', .T. }, ; //X3_TITSPA
	{ 'Level 5 Val.', .T. }, ; //X3_TITENG
	{ 'Valor Nível 5', .T. }, ; //X3_DESCRIC
	{ 'Valor nivel 5', .T. }, ; //X3_DESCSPA
	{ 'Level 5 Value', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999,999,999', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(154) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '3', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SBE', .T. }, ; //X3_ARQUIVO
	{ '28', .T. }, ; //X3_ORDEM
	{ 'BE_VALNV6', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 20, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Vl. Niv 6', .T. }, ; //X3_TITULO
	{ 'Val. Niv 6', .T. }, ; //X3_TITSPA
	{ 'Level 6 Val.', .T. }, ; //X3_TITENG
	{ 'Valor Nível 6', .T. }, ; //X3_DESCRIC
	{ 'Valor nivel 6', .T. }, ; //X3_DESCSPA
	{ 'Level 6 Value', .T. }, ; //X3_DESCENG
	{ '@E 999,999,999,999,999', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(154) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '3', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela DCY
//
aAdd( aSX3, { ;
	{ 'DCY', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'DCY_DPROD', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 30, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Produto', .T. }, ; //X3_TITULO
	{ 'Producto', .T. }, ; //X3_TITSPA
	{ 'Product', .T. }, ; //X3_TITENG
	{ 'Descrição do Produto', .T. }, ; //X3_DESCRIC
	{ 'Descripcion de Producto', .T. }, ; //X3_DESCSPA
	{ 'Product description', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'RetField("SB1",1,xFilial("SB1")+DCY->DCY_PROD,"SB1->B1_DESC")', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'RetField("SB1",1,xFilial("SB1")+DCY->DCY_PROD,"SB1->B1_DESC")', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCY', .T. }, ; //X3_ARQUIVO
	{ '09', .T. }, ; //X3_ORDEM
	{ 'DCY_PRDORI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Prd. Origem', .T. }, ; //X3_TITULO
	{ 'Prod. Origen', .T. }, ; //X3_TITSPA
	{ 'Source Prod', .T. }, ; //X3_TITENG
	{ 'Produto Origem', .T. }, ; //X3_DESCRIC
	{ 'Producto origen', .T. }, ; //X3_DESCSPA
	{ 'Source Product', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '30', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela DCM
//
aAdd( aSX3, { ;
	{ 'DCM', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'DCM_GERAIN', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Gera Inv', .T. }, ; //X3_TITULO
	{ 'Genera Inv', .T. }, ; //X3_TITSPA
	{ 'Gen Inv', .T. }, ; //X3_TITENG
	{ 'Gera Inventário', .T. }, ; //X3_DESCRIC
	{ 'Genera inventario', .T. }, ; //X3_DESCSPA
	{ 'Generates Inventory', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '1=Sí;2=No', .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '"2"', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela DCN
//
aAdd( aSX3, { ;
	{ 'DCN', .T. }, ; //X3_ARQUIVO
	{ '23', .T. }, ; //X3_ORDEM
	{ 'DCN_CODINV', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 9	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cod Inv', .T. }, ; //X3_TITULO
	{ 'Cód Inv', .T. }, ; //X3_TITSPA
	{ 'Inv Code', .T. }, ; //X3_TITENG
	{ 'Cód. Inventário', .T. }, ; //X3_DESCRIC
	{ 'Cód. Inventario', .T. }, ; //X3_DESCSPA
	{ 'Inventory Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela DCX
//
aAdd( aSX3, { ;
	{ 'DCX', .T. }, ; //X3_ARQUIVO
	{ '11', .T. }, ; //X3_ORDEM
	{ 'DCX_QTVOLU', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 4 , .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Qtde.Volumes', .T. }, ; //X3_TITULO
	{ 'Cant.Volum', .T. }, ; //X3_TITSPA
	{ 'Volumes Qty', .T. }, ; //X3_TITENG
	{ 'Quantidade de Volumes', .T. }, ; //X3_DESCRIC
	{ 'Cantidad de volumenes', .T. }, ; //X3_DESCSPA
	{ 'Volumes Quantity', .T. }, ; //X3_DESCENG
	{ '@E 9,999', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCX', .T. }, ; //X3_ARQUIVO
	{ '12', .T. }, ; //X3_ORDEM
	{ 'DCX_CODUSU', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6 , .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cod.Usuário', .T. }, ; //X3_TITULO
	{ 'Cód.Usuario', .T. }, ; //X3_TITSPA
	{ 'User Code', .T. }, ; //X3_TITENG
	{ 'Código do Usuário Sistema', .T. }, ; //X3_DESCRIC
	{ 'Código usuario sistema', .T. }, ; //X3_DESCSPA
	{ 'System User Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCX', .T. }, ; //X3_ARQUIVO
	{ '13', .T. }, ; //X3_ORDEM
	{ 'DCX_NOMUSU', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 30, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Nome Usuário', .T. }, ; //X3_TITULO
	{ 'Nome Usuario', .T. }, ; //X3_TITSPA
	{ 'User Name', .T. }, ; //X3_TITENG
	{ 'Nome do Usuário Sistema', .T. }, ; //X3_DESCRIC
	{ 'Nombre usuario sistema', .T. }, ; //X3_DESCSPA
	{ 'System User Name', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'Posicione("DCD",1,XFILIAL("DCD")+DCX->DCX_CODUSU,"DCD_NOMFUN")', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'Posicione("DCD",1,XFILIAL("DCD")+DCX->DCX_CODUSU,"DCD_NOMFUN")', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela DCW
//
aAdd( aSX3, { ;
	{ 'DCW', .T. }, ; //X3_ARQUIVO
	{ '04', .T. }, ; //X3_ORDEM
	{ 'DCW_SITEMB', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1 , .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Situação', .T. }, ; //X3_TITULO
	{ 'Situación', .T. }, ; //X3_TITSPA
	{ 'Status', .T. }, ; //X3_TITENG
	{ 'Situação da Conferência', .T. }, ; //X3_DESCRIC
	{ 'Situac. de Verificacion', .T. }, ; //X3_DESCSPA
	{ 'Checking Status', .T. }, ; //X3_DESCENG
	{ '9', .T. }, ; //X3_PICTURE
	{ 'Pertence("1234567")'				, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"1"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Não Iniciado;2=Vol.Andamento;3=Vol.Confer.;4=Vol.Confer.c/Diverg.;5=Prod.Andamento;6=Prod.Confer.;7=Prod.Confer.c/Diverg.', .T. }, ; //X3_CBOX
	{ '1=Nao Iniciado;2=Vol.Andamento;3=Vol.Confer.;4=Vol.Confer.c/Diverg.;5=Prod.Andamento;6=Prod.Confer.;7=Prod.Confer.c/Diverg.', .T. }, ; //X3_CBOXSPA
	{ '1=Not Started;2=Progress Vol.;3=Vol.Verif.;4=Vol.Verif.w/Diverg.;5=Prod.Progress;6=Prod.Verif.;7=Prod.Verif.w/Dive', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCW', .T. }, ; //X3_ARQUIVO
	{ '06', .T. }, ; //X3_ORDEM
	{ 'DCW_QTVOLU', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 4 , .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Qtde.Volumes', .T. }, ; //X3_TITULO
	{ 'Cant.Volumen', .T. }, ; //X3_TITSPA
	{ 'Volumes Qty', .T. }, ; //X3_TITENG
	{ 'Quantidade de Volumes', .T. }, ; //X3_DESCRIC
	{ 'Cantidad de volumenes', .T. }, ; //X3_DESCSPA
	{ 'Volumes Quantity', .T. }, ; //X3_DESCENG
	{ '@E 9,999', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCW', .T. }, ; //X3_ARQUIVO
	{ '07', .T. }, ; //X3_ORDEM
	{ 'DCW_QTCONF', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 4 , .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Qt.Conf.Volu', .T. }, ; //X3_TITULO
	{ 'Cant.Verif.V', .T. }, ; //X3_TITSPA
	{ 'Volume Qty', .T. }, ; //X3_TITENG
	{ 'Qtde. Conferida Volumes', .T. }, ; //X3_DESCRIC
	{ 'Cant. Verific. Volumenes', .T. }, ; //X3_DESCSPA
	{ 'Volumes Checked Qty', .T. }, ; //X3_DESCENG
	{ '@E 9,999', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCW', .T. }, ; //X3_ARQUIVO
	{ '08', .T. }, ; //X3_ORDEM
	{ 'DCW_QTDIFE', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 4 , .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Qt.Dife.Volu', .T. }, ; //X3_TITULO
	{ 'Can.Dife.Vol', .T. }, ; //X3_TITSPA
	{ 'Volume Diff', .T. }, ; //X3_TITENG
	{ 'Qtde. Diferenca Volumes', .T. }, ; //X3_DESCRIC
	{ 'Cant. Diferenc Volumenes', .T. }, ; //X3_DESCSPA
	{ 'Volumes Difference Qty', .T. }, ; //X3_DESCENG
	{ '@E 9,999', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'DCW->DCW_QTVOLU - DCW->DCW_QTCONF', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'DCW->DCW_QTVOLU - DCW->DCW_QTCONF', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCW', .T. }, ; //X3_ARQUIVO
	{ '09', .T. }, ; //X3_ORDEM
	{ 'DCW_CODUSU', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6 , .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cod.Usuário', .T. }, ; //X3_TITULO
	{ 'Cód.Usuario', .T. }, ; //X3_TITSPA
	{ 'User Code', .T. }, ; //X3_TITENG
	{ 'Código do Usuário Sistema', .T. }, ; //X3_DESCRIC
	{ 'Código usuario sistema', .T. }, ; //X3_DESCSPA
	{ 'System User Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCW', .T. }, ; //X3_ARQUIVO
	{ '10', .T. }, ; //X3_ORDEM
	{ 'DCW_NOMUSU', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 30, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Nome Usuário', .T. }, ; //X3_TITULO
	{ 'Nome Usuario', .T. }, ; //X3_TITSPA
	{ 'User Name', .T. }, ; //X3_TITENG
	{ 'Nome do Usuário Sistema', .T. }, ; //X3_DESCRIC
	{ 'Nome do Usuario Sistema', .T. }, ; //X3_DESCSPA
	{ 'System User Name', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'Posicione("DCD",1,XFILIAL("DCD")+DCW->DCW_CODUSU,"DCD_NOMFUN")', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'Posicione("DCD",1,XFILIAL("DCD")+DCW->DCW_CODUSU,"DCD_NOMFUN")', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCW', .T. }, ; //X3_ARQUIVO
	{ '03', .T. }, ; //X3_ORDEM
	{ 'DCW_TPCONF', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1 , .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Tipo Conf.', .T. }, ; //X3_TITULO
	{ '', .T. }, ; //X3_TITSPA
	{ '', .T. }, ; //X3_TITENG
	{ 'Tipo da Conferência', .T. }, ; //X3_DESCRIC
	{ '', .T. }, ; //X3_DESCSPA
	{ '', .T. }, ; //X3_DESCENG
	{ '9', .T. }, ; //X3_PICTURE
	{ 'Pertence("12")', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"1"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Pré-Nota;2=Documento Entrada', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela DCU
//
aAdd( aSX3, { ;
	{ 'DCU', .T. }, ; //X3_ARQUIVO
	{ '17', .T. }, ; //X3_ORDEM
	{ 'DCU_STCONF', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Status Conf.', .T. }, ; //X3_TITULO
	{ 'Estatus Veri', .T. }, ; //X3_TITSPA
	{ 'Verif Status', .T. }, ; //X3_TITENG
	{ 'Status da Conferência', .T. }, ; //X3_DESCRIC
	{ 'Estatus de verificación', .T. }, ; //X3_DESCSPA
	{ 'Verification Status', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"1"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Não Conferido;2=Conferido', .T. }, ; //X3_CBOX
	{ '1=No verificado;2=Verificado', .T. }, ; //X3_CBOXSPA
	{ '1=Not Checked;2=Checked', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DCU', .T. }, ; //X3_ARQUIVO
	{ '18', .T. }, ; //X3_ORDEM
	{ 'DCU_TRANSP', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Cód. Transp.', .T. }, ; //X3_TITULO
	{ 'Cód. Transp.', .T. }, ; //X3_TITSPA
	{ 'Carrier Cd', .T. }, ; //X3_TITENG
	{ 'Código da Transportadora', .T. }, ; //X3_DESCRIC
	{ 'Código da Transportadora', .T. }, ; //X3_DESCSPA
	{ 'Carrier Code', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'SA4', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela SBZ
//
aAdd( aSX3, { ;
	{ 'SBZ', .T. }, ; //X3_ARQUIVO
	{ '58', .T. }, ; //X3_ORDEM
	{ 'BZ_LOCALIZ ', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Contr.Endere', .T. }, ; //X3_TITULO
	{ 'Contr.Direcc', .T. }, ; //X3_TITSPA
	{ 'Address Cont', .T. }, ; //X3_TITENG
	{ 'Controla Endereçamento', .T. }, ; //X3_DESCRIC
	{ 'Controla ubicacion', .T. }, ; //X3_DESCSPA
	{ 'Control Address', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("SN")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"N"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ 'S=Sim;N=Não', .T. }, ; //X3_CBOX
	{ 'S=Si;N=No', .T. }, ; //X3_CBOXSPA
	{ 'S=Yes;N=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SBZ', .T. }, ; //X3_ARQUIVO
	{ '59', .T. }, ; //X3_ORDEM
	{ 'BZ_CTRWMS ', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Ctr WMS', .T. }, ; //X3_TITULO
	{ 'Ctr WMS', .T. }, ; //X3_TITSPA
	{ 'WMS Ctr', .T. }, ; //X3_TITENG
	{ 'Controla WMS', .T. }, ; //X3_DESCRIC
	{ 'Controla WMS', .T. }, ; //X3_DESCSPA
	{ 'Control WMS', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("12")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"2"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ 'S=Si;N=No', .T. }, ; //X3_CBOXSPA
	{ 'S=Yes;N=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela SB5
//
aAdd( aSX3, { ;
	{ 'SB5', .T. }, ; //X3_ARQUIVO
	{ 'K2', .T. }, ; //X3_ORDEM
	{ 'B5_ARREQTD', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Arred.Qt.Dis', .T. }, ; //X3_TITULO
	{ 'Arred.Qt.Dis', .T. }, ; //X3_TITSPA
	{ 'Arred.Qt.Dis', .T. }, ; //X3_TITENG
	{ 'Arredonda Qt Distribuição', .T. }, ; //X3_DESCRIC
	{ 'Arredonda Qt Distribuição', .T. }, ; //X3_DESCSPA
	{ 'Arredonda Qt Distribuição', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ 'Pertence("12")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"2"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '4', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela D11
//
aAdd( aSX3, { ;
	{ 'D11', .T. }, ; //X3_ARQUIVO
	{ '10', .T. }, ; //X3_ORDEM
	{ 'D11_MNTPRD', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Mont Prd', .T. }, ; //X3_TITULO
	{ 'Mont Prd', .T. }, ; //X3_TITSPA
	{ 'Assemb Prd', .T. }, ; //X3_TITENG
	{ 'Monta Produto', .T. }, ; //X3_DESCRIC
	{ 'Monta Producto', .T. }, ; //X3_DESCSPA
	{ 'Assemble Product', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '1=Si;2=No', .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela D07
//
aAdd( aSX3, { ;
	{ 'D07', .T. }, ; //X3_ARQUIVO
	{ '19', .T. }, ; //X3_ORDEM
	{ 'D07_QTORIE', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 11, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt. Orig Ent', .T. }, ; //X3_TITULO
	{ 'Cnt.Orig Ent', .T. }, ; //X3_TITSPA
	{ 'Orig Inf Amt', .T. }, ; //X3_TITENG
	{ 'Quant original entrada', .T. }, ; //X3_DESCRIC
	{ 'Cant. Original entrada', .T. }, ; //X3_DESCSPA
	{ 'Original inflow amount', .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D07', .T. }, ; //X3_ARQUIVO
	{ '20', .T. }, ; //X3_ORDEM
	{ 'D07_QTORID', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 11, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt. Orig Dis', .T. }, ; //X3_TITULO
	{ 'Can.Orig Dis', .T. }, ; //X3_TITSPA
	{ 'Orig Amt Dis', .T. }, ; //X3_TITENG
	{ 'Qtd original distribuida', .T. }, ; //X3_DESCRIC
	{ 'Cant Original distribuida', .T. }, ; //X3_DESCSPA
	{ 'Original Amount Distrib.', .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela D08
//
aAdd( aSX3, { ;
	{ 'D08', .T. }, ; //X3_ARQUIVO
	{ '20', .T. }, ; //X3_ORDEM
	{ 'D08_QTORID', .T. }, ; //X3_CAMPO
	{ 'N', .T. }, ; //X3_TIPO
	{ 11, .T. }, ; //X3_TAMANHO
	{ 2	, .T. }, ; //X3_DECIMAL
	{ 'Qt. Orig Dis', .T. }, ; //X3_TITULO
	{ 'Cant. Orig D', .T. }, ; //X3_TITSPA
	{ 'Dist Orig Qt', .T. }, ; //X3_TITENG
	{ 'Qtd original distribuida', .T. }, ; //X3_DESCRIC
	{ 'Ctd original distribuida', .T. }, ; //X3_DESCSPA
	{ 'Distributed Origin Qty', .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D08', .T. }, ; //X3_ARQUIVO
	{ '21', .T. }, ; //X3_ORDEM
	{ 'D08_DATENT', .T. }, ; //X3_CAMPO
	{ 'D', .T. }, ; //X3_TIPO
	{ 8, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Data da Entr', .T. }, ; //X3_TITULO
	{ 'Fch. Entr', .T. }, ; //X3_TITSPA
	{ 'Dt. Delivery', .T. }, ; //X3_TITENG
	{ 'Data da Entrega', .T. }, ; //X3_DESCRIC
	{ 'Fecha de entrega', .T. }, ; //X3_DESCSPA
	{ 'Delivery Of Date', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela D12
//
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '79', .T. }, ; //X3_ORDEM
	{ 'D12_NUMERO', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Número Ocorr', .T. }, ; //X3_TITULO
	{ 'Número Ocurr', .T. }, ; //X3_TITSPA
	{ 'Occur No', .T. }, ; //X3_TITENG
	{ 'Número da Ocorrência', .T. }, ; //X3_DESCRIC
	{ 'Numero da Ocorrencia', .T. }, ; //X3_DESCSPA
	{ 'Occurrence Number', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '80', .T. }, ; //X3_ORDEM
	{ 'D12_IMPETI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sol. Imp. Et', .T. }, ; //X3_TITULO
	{ 'Sol. Imp. Et', .T. }, ; //X3_TITSPA
	{ 'Req Lab Tax', .T. }, ; //X3_TITENG
	{ 'Solicita Imp. Etiqueta?', .T. }, ; //X3_DESCRIC
	{ 'Solicita Imp. Etiqueta?', .T. }, ; //X3_DESCSPA
	{ 'Request Label Print?', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '1=Si;2=No', .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'D12', .T. }, ; //X3_ARQUIVO
	{ '81', .T. }, ; //X3_ORDEM
	{ 'D12_PRAUTO', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'Per. Re. Aut', .T. }, ; //X3_TITULO
	{ 'Per. Re. Aut', .T. }, ; //X3_TITSPA
	{ 'Autom Rest', .T. }, ; //X3_TITENG
	{ 'Perm. reinicio automático', .T. }, ; //X3_DESCRIC
	{ 'Perm. reinicio automático', .T. }, ; //X3_DESCSPA
	{ 'Automatic Restart Perm', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ 'Pertence("12")', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '1=Si;2=No', .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela DC5
//
aAdd( aSX3, { ;
	{ 'DC5', .T. }, ; //X3_ARQUIVO
	{ '40', .T. }, ; //X3_ORDEM
	{ 'DC5_IMPETI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Sol. Imp. Et', .T. }, ; //X3_TITULO
	{ 'Sol. Imp. Et', .T. }, ; //X3_TITSPA
	{ 'Imp Etiqueta', .T. }, ; //X3_TITENG
	{ 'Solicita Imp. Etiqueta?', .T. }, ; //X3_DESCRIC
	{ 'Solicita Imp. Etiqueta?', .T. }, ; //X3_DESCSPA
	{ 'Solicita Imp. Etiqueta?', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ 'StaticCall(WMSA070,WhenField,A,B)', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'DC5', .T. }, ; //X3_ARQUIVO
	{ '41', .T. }, ; //X3_ORDEM
	{ 'DC5_MLTATI', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1	, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Mult. Ativ.', .T. }, ; //X3_TITULO
	{ 'Mult. Activ.', .T. }, ; //X3_TITSPA
	{ 'Asset Mult.', .T. }, ; //X3_TITENG
	{ 'Mult. Ativ.', .T. }, ; //X3_DESCRIC
	{ 'Mult. Activ', .T. }, ; //X3_DESCSPA
	{ 'Asset Mult.', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("012") .And. StaticCall(WMSA070,ValidField,A,B,C)', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"0"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '0=Não Utiliza;1=Automático/Norma;2=Pergunta', .T. }, ; //X3_CBOX
	{ '0=No utiliza;1=Automático/Norma;2=Pregunta', .T. }, ; //X3_CBOXSPA
	{ '0=Not Us;1=Automatic/Rule;2=Question', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '"2"', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME	
//
// Campos Tabela D0E
//
aAdd( aSX3, { ;
	{ 'D0E', .T. }, ; //X3_ARQUIVO
	{ '10', .T. }, ; //X3_ORDEM
	{ 'D0E_DPROD', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 40, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Des. Produto', .T. }, ; //X3_TITULO
	{ 'Des. Producto', .T. }, ; //X3_TITSPA
	{ 'Product Desc.', .T. }, ; //X3_TITENG
	{ 'Descrição do produto', .T. }, ; //X3_DESCRIC
	{ 'Descripción del producto', .T. }, ; //X3_DESCSPA
	{ 'Product Description', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ 'Posicione("SB1",1,xFilial("SB1")+D0E_PRODUT,"SB1->B1_DESC")', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'V', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ 'Posicione("SB1",1,xFilial("SB1")+D0E_PRODUT,"SB1->B1_DESC")', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
	//
// Campos Tabela SDB - Alteração do tamanho do campo DB_IDMOVTO P/ 10
//
aAdd( aSX3, { ;
	{ 'SDB', .T. }, ; //X3_ARQUIVO
	{ '', .F. }, ; //X3_ORDEM
	{ 'DB_IDMOVTO', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 10, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'ID Movto', .F. }, ; //X3_TITULO
	{ 'ID Mov.', .F. }, ; //X3_TITSPA
	{ 'Movement ID', .F. }, ; //X3_TITENG
	{ 'Identificador Movimento', .F. }, ; //X3_DESCRIC
	{ 'Identificador movimiento', .F. }, ; //X3_DESCSPA
	{ 'Movement identifier', .F. }, ; //X3_DESCENG
	{ '', .F. }, ; //X3_PICTURE
	{ '', .F. }, ; //X3_VALID
	{ '', .F. }, ; //X3_USADO
	{ '', .F. }, ; //X3_RELACAO
	{ '', .F. }, ; //X3_F3
	{ 0, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .F. }, ; //X3_RESERV
	{ '', .F. }, ; //X3_CHECK
	{ '', .F. }, ; //X3_TRIGGER
	{ 'S', .F. }, ; //X3_PROPRI
	{ 'N', .F. }, ; //X3_BROWSE
	{ 'A', .F. }, ; //X3_VISUAL
	{ 'R', .F. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .F. }, ; //X3_CBOX
	{ '', .F. }, ; //X3_CBOXSPA
	{ '', .F. }, ; //X3_CBOXENG
	{ '', .F. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .F. }, ; //X3_INIBRW
	{ '', .F. }, ; //X3_GRPSXG
	{ '', .F. }, ; //X3_FOLDER
	{ '', .F. }, ; //X3_CONDSQL
	{ '', .F. }, ; //X3_CHKSQL
	{ '', .F. }, ; //X3_IDXSRV
	{ 'N', .F. }, ; //X3_ORTOGRA
	{ '', .F. }, ; //X3_TELA
	{ '', .F. }, ; //X3_POSLGT
	{ 'N', .F. }, ; //X3_IDXFLD
	{ '', .F. }, ; //X3_AGRUP
	{ '', .F. }, ; //X3_MODAL
	{ '', .F. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'SDB', .T. }, ; //X3_ARQUIVO
	{ '06', .T. }, ; //X3_ORDEM
	{ 'DB_LOCALIZ', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 15, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'Endereço', .T. }, ; //X3_TITULO
	{ 'Ubicacion', .T. }, ; //X3_TITSPA
	{ 'Address', .T. }, ; //X3_TITENG
	{ 'Endereço', .T. }, ; //X3_DESCRIC
	{ 'Ubicacion', .T. }, ; //X3_DESCSPA
	{ 'Address', .T. }, ;//X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Vazio() .Or. (ExistCpo("SBE",M->DA_LOCAL+M->DB_LOCALIZ) .And. BloqEndWMS())', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ;  //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela DCF
//
aAdd( aSX3, { ;
	{ 'DCF', .T. }, ; //X3_ARQUIVO
	{ '40', .T. }, ; //X3_ORDEM
	{ 'DCF_CODPLN', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 6, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'Cód. Plano', .T. }, ; //X3_TITULO
	{ 'Cód. Plano', .T. }, ; //X3_TITSPA
	{ 'Cód. Plano', .T. }, ; //X3_TITENG
	{ 'Código do plano moviment.', .T. }, ; //X3_DESCRIC
	{ 'Código do plano moviment.', .T. }, ; //X3_DESCSPA
	{ 'Código do plano moviment.', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ '', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela CBN
//
aAdd( aSX3, {{'CBN',.T.},{'01',.T.},{'CBN_FILIAL',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.F.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'033',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.},{'N',.T.},{'S',.T.}} )
aAdd( aSX3, {{'CBN',.T.},{'02',.T.},{'CBN_DOC',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Num. Doc',.T.},{'Num. Doc',.T.},{'Doc. No.',.T.},{'Número Documento',.T.},{'Numero Documento',.T.},{'Document No.',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.F.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'018',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.},{'N',.T.},{'S',.T.}} )
aAdd( aSX3, {{'CBN',.T.},{'03',.T.},{'CBN_SERIE',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Serie',.T.},{'Serie',.T.},{'Series',.T.},{'Serie do Documento',.T.},{'Serie del documento',.T.},{'Document Series',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.F.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.},{'N',.T.},{'S',.T.}} )
aAdd( aSX3, {{'CBN',.T.},{'04',.T.},{'CBN_FORNEC',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Fornecedor',.T.},{'Proveedor',.T.},{'Supplier',.T.},{'Código do do Fornecedor',.T.}, {'Codigo del proveedor',.T.},{'Supplier Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.F.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'001',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.},{'N',.T.},{'S',.T.}} )
aAdd( aSX3, {{'CBN',.T.},{'05',.T.},{'CBN_LOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja',.T.},{'Tienda',.T.},{'Unit',.T.}        ,{'Loja do Fornecedor',.T.},{'Tienda del proveedor',.T.},{'Supplier Unit',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.F.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'002',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.},{'N',.T.},{'S',.T.}} )
aAdd( aSX3, {{'CBN',.T.},{'06',.T.},{'CBN_PRODU',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Produto',.T.},{'Producto',.T.},{'Product',.T.},{'Produto',.T.},{'Producto',.T.},{'Product',.T.},{'@!',.T.},{'ExistCpo("SB1")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'',.T.},{'SB1',.T.},{1,.T.},{Chr(151) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.F.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'030',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.},{'N',.T.},{'S',.T.}} )
aAdd( aSX3, {{'CBN',.T.},{'07',.T.},{'CBN_QUANT',.T.},{'N',.T.},{11,.T.},{2,.T.},{'Quantidade',.T.},{'Cantidad',.T.},{'Amount',.T.},{'Quantidade',.T.},{'Cantidad',.T.},{'Amount',.T.},{'@E 99,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.F.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.},{'N',.T.},{'S',.T.}} )
aAdd( aSX3, {{'CBN',.T.},{'08',.T.},{'CBN_QTDCON',.T.},{'N',.T.},{11,.T.},{2,.T.},{'Qtd. Conf',.T.},{'Ctd. Conf',.T.},{'Chk Amt',.T.},{'Quantidade Conferida',.T.},{'Cantidad Confere',.T.},{'Checked Amount',.T.},{'@E 99,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.F.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.},{'N',.T.},{'S',.T.}} )
aAdd( aSX3, {{'CBN',.T.},{'09',.T.},{'CBN_LOTECT',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Lote        ',.T.},{'Lote        ',.T.},{'Lot         ',.T.},{'Lote        ',.T.},{'Lote        ',.T.},{'Lot         ',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.},{'N',.T.},{'S',.T.}} )
aAdd( aSX3, {{'CBN',.T.},{'10',.T.},{'CBN_NUMLOT',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Sub-Lote    ',.T.},{'Sublote     ',.T.},{'Sublot      ',.T.},{'Sub-Lote                 ',.T.},{'SubLote                 ',.T.},{'Sublot',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.},{'N',.T.},{'S',.T.}} )
aAdd( aSX3, {{'CBN',.T.},{'11',.T.},{'CBN_DTVALI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Valid. Lote ',.T.},{'Validez Lote',.T.},{'Lot Validity',.T.},{'Validade do Lote inform',.T.},{'Validez de Lote Informado',.T.},{'Informed Lot Validity    ',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.},{'N',.T.},{'S',.T.}} )
aAdd( aSX3, {{'CBN',.T.},{'12',.T.},{'CBN_ITEM',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Item',.T.},{'Item',.T.},{'Item',.T.},{'Item',.T.},{'Item',.T.},{'Item',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.},{'N',.T.},{'S',.T.}} )
//
// Campos Tabela D00
//
aAdd( aSX3, { ;
	{ 'D00', .T. }, ; //X3_ARQUIVO
	{ '29', .T. }, ; //X3_ORDEM
	{ 'D00_LIBEST', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'Lib. Estorno', .T. }, ; //X3_TITULO
	{ 'Lib. Revers.', .T. }, ; //X3_TITSPA
	{ 'Rel Rev', .T. }, ; //X3_TITENG
	{ 'Libera o estorno', .T. }, ; //X3_DESCRIC
	{ 'Libera la reversión', .T. }, ; //X3_DESCSPA
	{ 'Release Reversal', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela D0D
//
aAdd( aSX3, { ;
	{ 'D0D', .T. }, ; //X3_ARQUIVO
	{ '12', .T. }, ; //X3_ORDEM
	{ 'D0D_LIBEST', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'Lib. Estorno', .T. }, ; //X3_TITULO
	{ 'Lib. Revers.', .T. }, ; //X3_TITSPA
	{ 'Rel Rev', .T. }, ; //X3_TITENG
	{ 'Libera o estorno', .T. }, ; //X3_DESCRIC
	{ 'Libera la reversión', .T. }, ; //X3_DESCSPA
	{ 'Release Reversal', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '1=Sí;2=No', .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela DCS
//
aAdd( aSX3, { ;
	{ 'DCS', .T. }, ; //X3_ARQUIVO
	{ '15', .T. }, ; //X3_ORDEM
	{ 'DCS_LIBEST', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'Lib. Estorno', .T. }, ; //X3_TITULO
	{ 'Lib.Revers', .T. }, ; //X3_TITSPA
	{ 'Rel Reversal', .T. }, ; //X3_TITENG
	{ 'Libera o estorno.', .T. }, ; //X3_DESCRIC
	{ 'Libera la reversión', .T. }, ; //X3_DESCSPA
	{ 'Release reversal...', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'V', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '1=Si;2=No', .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela DCF
//
aAdd( aSX3, { ;
	{ 'DCF', .T. }, ; //X3_ARQUIVO
	{ '18', .T. }, ; //X3_ORDEM
	{ 'DCF_REGRA', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1, .T. }, ; //X3_TAMANHO
	{ 0	, .T. }, ; //X3_DECIMAL
	{ 'Regra Abast.', .T. }, ; //X3_TITULO
	{ 'Regla Sumin.', .T. }, ; //X3_TITSPA
	{ 'Suppl.Rule', .T. }, ; //X3_TITENG
	{ 'Regra p/Abastecimento', .T. }, ; //X3_DESCRIC
	{ 'Regla p/Suministro', .T. }, ; //X3_DESCSPA
	{ 'Supply Rule', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("1234")', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(130) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ '', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Lote;2=Série;3=Data/Seq Abast;4=Data', .T. }, ; //X3_CBOX
	{ '1=Lote;2=Serie;3=Fecha', .T. }, ; //X3_CBOXSPA
	{ '1=Lot;2=Series;3=Date', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela SC9
//
aAdd( aSX3, { ;
	{ 'SC9', .T. }, ; //X3_ARQUIVO
	{ '51', .T. }, ; //X3_ORDEM
	{ 'C9_REGWMS', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'Regra WMS', .T. }, ; //X3_TITULO
	{ 'Regla WMS', .T. }, ; //X3_TITSPA
	{ 'WMS Rule', .T. }, ; //X3_TITENG
	{ 'Regra de apanhe do WMS', .T. }, ; //X3_DESCRIC
	{ 'Regla de recolecc. de WMS', .T. }, ; //X3_DESCSPA
	{ 'WMS Picking Rule', .T. }, ; //X3_DESCENG
	{ '9', .T. }, ; //X3_PICTURE
	{ 'Pertence("1234")', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ '', .T. }, ; //X3_PROPRI
	{ '', .T. }, ; //X3_BROWSE
	{ '', .T. }, ; //X3_VISUAL
	{ '', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Lote;2=Série;3=Data/Seq Abast;4=Data', .T. }, ; //X3_CBOX
	{ '1=Lote;2=Numero de Serie;3=Fecha', .T. }, ; //X3_CBOXSPA
	{ '1=Lot;2=Series Number;3=Date', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela DC6
//
aAdd( aSX3, { ;
	{ 'DC6', .T. }, ; //X3_ARQUIVO
	{ '17', .T. }, ; //X3_ORDEM
	{ 'DC6_SOLEND', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'Solic. End.', .T. }, ; //X3_TITULO
	{ 'Solic. End.', .T. }, ; //X3_TITSPA
	{ 'Solic. End.', .T. }, ; //X3_TITENG
	{ 'Solic. End.', .T. }, ; //X3_DESCRIC
	{ 'Solic. End.', .T. }, ; //X3_DESCSPA
	{ 'Solic. End.', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Pertence("012")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"1"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'S', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '0=Origem/Destino;1=Origem/Origem;2=Destino/Destino', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '"0"', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ '', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ '', .T. }, ; //X3_MODAL
	{ '', .T. }} ) //X3_PYME
//
// Campos Tabela DCM
//
aAdd( aSX3, { ;
	{ 'DCM', .T. }, ; //X3_ARQUIVO
	{ '05', .T. }, ; //X3_ORDEM
	{ 'DCM_GERAIN', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'Gera Inv', .T. }, ; //X3_TITULO
	{ 'Genera Inv', .T. }, ; //X3_TITSPA
	{ 'Gera Inv', .T. }, ; //X3_TITENG
	{ 'Gera Inventário', .T. }, ; //X3_DESCRIC
	{ 'Genera inventario', .T. }, ; //X3_DESCSPA
	{ 'Generates Inventory', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ '', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"2"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não', .T. }, ; //X3_CBOX
	{ '1=Sí;2=No', .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '"2"', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DCM', .T. }, ; //X3_ARQUIVO
	{ '06', .T. }, ; //X3_ORDEM
	{ 'DCM_BLQEND', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 1, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'Blq Endereço', .T. }, ; //X3_TITULO
	{ 'Blq Ubicac.', .T. }, ; //X3_TITSPA
	{ 'Address Bloc', .T. }, ; //X3_TITENG
	{ 'Bloqueio do endereço', .T. }, ; //X3_DESCRIC
	{ 'Bloqueo de ubicación', .T. }, ; //X3_DESCSPA
	{ 'Block Address', .T. }, ; //X3_DESCENG
	{ '', .T. }, ; //X3_PICTURE
	{ 'Pertence("0123")', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '"0"', .T. }, ; //X3_RELACAO
	{ '', .T. }, ; //X3_F3
	{ 0, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ 'S', .T. }, ; //X3_PROPRI
	{ 'N', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '0=Não Utiliza;1=Bloqueio Geral;2=Bloqueio Entrada;3=Bloqueio Saída', .T. }, ; //X3_CBOX
	{ '0=No utiliza;1=Bloqueo general;2=Bloqueo entrada;3=Bloqueo salida', .T. }, ; //X3_CBOXSPA
	{ '0=Not Use;1=General Block;2=Inflow Block;3=Outflow Block', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
	
//
// Campos Tabela SD7
//
aAdd( aSX3, { ;
	{ 'SD7', .T. }, ; //X3_ARQUIVO
	{ '38', .T. }, ; //X3_ORDEM
	{ 'D7_SERVIC', .T. }, ; //X3_CAMPO
	{ 'C', .T. }, ; //X3_TIPO
	{ 3, .T. }, ; //X3_TAMANHO
	{ 0, .T. }, ; //X3_DECIMAL
	{ 'Servico', .T. }, ; //X3_TITULO
	{ 'Servicio', .T. }, ; //X3_TITSPA
	{ 'Service', .T. }, ; //X3_TITENG
	{ 'Servico', .T. }, ; //X3_DESCRIC
	{ 'Servicio', .T. }, ; //X3_DESCSPA
	{ 'Service', .T. }, ; //X3_DESCENG
	{ '@!', .T. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCpo("DC5",,1)', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), .T. }, ; //X3_USADO
	{ '', .T. }, ; //X3_RELACAO
	{ 'DC5', .T. }, ; //X3_F3
	{ 1, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128), .T. }, ; //X3_RESERV
	{ '', .T. }, ; //X3_CHECK
	{ '', .T. }, ; //X3_TRIGGER
	{ '', .T. }, ; //X3_PROPRI
	{ '', .T. }, ; //X3_BROWSE
	{ 'A', .T. }, ; //X3_VISUAL
	{ 'R', .T. }, ; //X3_CONTEXT
	{ '', .F. }, ; //X3_OBRIGAT
	{ '', .F. }, ; //X3_VLDUSER
	{ '', .T. }, ; //X3_CBOX
	{ '', .T. }, ; //X3_CBOXSPA
	{ '', .T. }, ; //X3_CBOXENG
	{ '', .T. }, ; //X3_PICTVAR
	{ '', .F. }, ; //X3_WHEN
	{ '', .T. }, ; //X3_INIBRW
	{ '012', .T. }, ; //X3_GRPSXG
	{ '', .T. }, ; //X3_FOLDER
	{ '', .T. }, ; //X3_CONDSQL
	{ '', .T. }, ; //X3_CHKSQL
	{ 'N', .T. }, ; //X3_IDXSRV
	{ 'N', .T. }, ; //X3_ORTOGRA
	{ '', .T. }, ; //X3_TELA
	{ '1', .T. }, ; //X3_POSLGT
	{ 'N', .T. }, ; //X3_IDXFLD
	{ '', .T. }, ; //X3_AGRUP
	{ 'N', .T. }, ; //X3_MODAL
	{ 'S', .T. }} ) //X3_PYME
//
// Campos Tabela DCX
//
aAdd( aSX3, { ;
	{'D0K',.T.} , ; //X3_ARQUIVO
	{'01',.T.}  , ; //X3_ORDEM
	{'D0K_FILIAL',.T.} , ; //X3_CAMPO
	{'C',.T.}, ; //X3_TIPO
	{2,.T.}  , ; //X3_TAMANHO
	{0,.T.}	 , ; //X3_DECIMAL
	{'Filial',.T.}		, ; //X3_TITULO
	{'Sucursal',.T.}	, ; //X3_TITSPA
	{'Branch',.T.}		, ; //X3_TITENG
	{'Filial do Sistema',.T.}	, ; //X3_DESCRIC
	{'Sucursal do Sistema',.T.}	, ; //X3_DESCSPA
	{'System Branch',.T.}		, ; //X3_DESCENG
	{''	,.T.}, ; //X3_PICTURE
	{''	,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.} , ; //X3_USADO
	{'',.T.}	, ; //X3_RELACAO
	{'',.T.}	, ; //X3_F3	
	{1,.T.}		, ; //X3_NIVEL
	{Chr(128) + Chr(128),.T.}, ; //X3_RESERV
	{'',.T.}	, ; //X3_CHECK
	{'',.T.}	, ; //X3_TRIGGER
	{'',.T.}	, ; //X3_PROPRI
	{'',.T.}	, ; //X3_BROWSE
	{'',.T.}	, ; //X3_VISUAL
	{'',.T.}	, ; //X3_CONTEXT
	{'',.F.}	, ; //X3_OBRIGAT
	{'',.F.}	, ; //X3_VLDUSER
	{'',.T.}	, ; //X3_CBOX
	{'',.T.}	, ; //X3_CBOXSPA
	{'',.T.}	, ; //X3_CBOXENG
	{'',.T.}	, ; //X3_PICTVAR
	{'',.F.}	, ; //X3_WHEN
	{'',.T.}	, ; //X3_INIBRW
	{'033',.T.}	, ; //X3_GRPSXG
	{'',.T.}	, ; //X3_FOLDER
	{'',.T.}	, ; //X3_CONDSQL
	{'',.T.}	, ; //X3_CHKSQL
	{'N',.T.}	, ; //X3_IDXSRV
	{'',.T.}	, ; //X3_ORTOGRA
	{'',.T.}	, ; //X3_TELA
	{'1',.T.}	, ; //X3_POSLGT
	{'N',.T.}	, ; //X3_IDXFLD
	{'',.T.}	, ; //X3_AGRUP
	{'N',.T.}	, ; //X3_MODAL
	{'S',.T.} } ) //X3_PYME

aAdd( aSX3, { ;
	{'D0K',.T.}		, ; //X3_ARQUIVO
	{'02',.T.}		, ; //X3_ORDEM
	{'D0K_EMBARQ',.T.}	, ; //X3_CAMPO
	{'C',.T.}	, ; //X3_TIPO
	{6,.T.}		, ; //X3_TAMANHO
	{0,.T.}		, ; //X3_DECIMAL
	{'Recebimento',.T.}	, ; //X3_TITULO
	{'Recibo',.T.}		, ; //X3_TITSPA
	{'Receipt',.T.}		, ; //X3_TITENG
	{'Número do Recebimento',.T.}	, ; //X3_DESCRIC
	{'Numero de Recibo',.T.}	, ; //X3_DESCSPA
	{'Receipt Number',.T.}		, ; //X3_DESCENG
	{'999999',.T.}	, ; //X3_PICTURE
	{'',.T.}		, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.}		, ; //X3_USADO
	{'',.T.}	, ; //X3_RELACAO
	{'',.T.}	, ; //X3_F3
	{1,.T.}		, ; //X3_NIVEL
	{Chr(133) + Chr(128),.T.}	, ; //X3_RESERV
	{'',.T.}	, ; //X3_CHECK
	{'',.T.}	, ; //X3_TRIGGER
	{'',.T.}	, ; //X3_PROPRI
	{'S',.T.}	, ; //X3_BROWSE
	{'A',.T.}	, ; //X3_VISUAL
	{'R',.T.}	, ; //X3_CONTEXT
	{'',.F.}	, ; //X3_OBRIGAT
	{'',.F.}	, ; //X3_VLDUSER
	{'',.T.}	, ; //X3_CBOX
	{'',.T.}	, ; //X3_CBOXSPA
	{'',.T.}	, ; //X3_CBOXENG
	{'',.T.}	, ; //X3_PICTVAR
	{'',.F.}	, ; //X3_WHEN
	{'',.T.}	, ; //X3_INIBRW
	{'',.T.}	, ; //X3_GRPSXG
	{'',.T.}	, ; //X3_FOLDER
	{'',.T.}	, ; //X3_CONDSQL
	{'',.T.}	, ; //X3_CHKSQL
	{'N',.T.}	, ; //X3_IDXSRV
	{'',.T.}	, ; //X3_ORTOGRA
	{'',.T.}	, ; //X3_TELA
	{'1',.T.}	, ; //X3_POSLGT
	{'N',.T.}	, ; //X3_IDXFLD
	{'',.T.}	, ; //X3_AGRUP
	{'N',.T.}	, ; //X3_MODAL
	{'S',.T.}	} ) //X3_PYME

aAdd( aSX3, { ;
	{'D0K',.T.}			, ; //X3_ARQUIVO
	{'03',.T.}			, ; //X3_ORDEM
	{'D0K_DOC',.T.}		, ; //X3_CAMPO
	{'C',.T.}			, ; //X3_TIPO
	{9,.T.}				, ; //X3_TAMANHO
	{0,.T.}				, ; //X3_DECIMAL
	{'Documento',.T.}	, ; //X3_TITULO
	{'Documento',.T.}	, ; //X3_TITSPA
	{'Document',.T.}	, ; //X3_TITENG
	{'Número do Documento',.T.}	, ; //X3_DESCRIC
	{'Numero de Documento',.T.}	, ; //X3_DESCSPA
	{'Document Number',.T.}		, ; //X3_DESCENG
	{'@!',.T.}	, ; //X3_PICTURE
	{'',.T.}	, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.}	, ; //X3_USADO
	{'',.T.} 	, ; //X3_RELACAO
	{'',.T.}	, ; //X3_F3
	{1,.T.}		, ; //X3_NIVEL
	{Chr(133) + Chr(128),.T.} , ; //X3_RESERV
	{'',.T.}	, ; //X3_CHECK
	{'',.T.}	, ; //X3_TRIGGER
	{'',.T.}	, ; //X3_PROPRI
	{'S',.T.}	, ; //X3_BROWSE
	{'A',.T.}	, ; //X3_VISUAL
	{'R',.T.}	, ; //X3_CONTEXT
	{'',.F.}	, ; //X3_OBRIGAT
	{'',.F.}	, ; //X3_VLDUSER
	{'',.T.}	, ; //X3_CBOX
	{'',.T.}	, ; //X3_CBOXSPA
	{'',.T.}	, ; //X3_CBOXENG
	{'',.T.}	, ; //X3_PICTVAR
	{'',.F.}	, ; //X3_WHEN
	{'',.T.}	, ; //X3_INIBRW
	{'018',.T.}	, ; //X3_GRPSXG
	{'',.T.}	, ; //X3_FOLDER
	{'',.T.}	, ; //X3_CONDSQL
	{'',.T.}	, ; //X3_CHKSQL
	{'N',.T.}	, ; //X3_IDXSRV
	{'',.T.}	, ; //X3_ORTOGRA
	{'',.T.}	, ; //X3_TELA
	{'1',.T.}	, ; //X3_POSLGT
	{'N',.T.}	, ; //X3_IDXFLD
	{'',.T.}	, ; //X3_AGRUP
	{'N',.T.}	, ; //X3_MODAL
	{'S',.T.}	} ) //X3_PYME

aAdd( aSX3, { ;
	{'D0K',.T.}	, ; //X3_ARQUIVO
	{'04',.T.}	, ; //X3_ORDEM
	{'D0K_SERIE',.T.}	, ; //X3_CAMPO
	{'C',.T.}	, ; //X3_TIPO
	{3,.T.}		, ; //X3_TAMANHO
	{0,.T.}		, ; //X3_DECIMAL
	{'Série',.T.}	, ; //X3_TITULO
	{'Serie',.T.}	, ; //X3_TITSPA
	{'Series',.T.}	, ; //X3_TITENG
	{'Série do Documento',.T.}	, ; //X3_DESCRIC
	{'Serie del Documento',.T.}	, ; //X3_DESCSPA
	{'Document Series',.T.}		, ; //X3_DESCENG
	{'@!',.T.}	, ; //X3_PICTURE
	{'',.T.}	, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.}	, ; //X3_USADO
	{'',.T.}	, ; //X3_RELACAO
	{'',.T.}	, ; //X3_F3
	{1,.T.}		, ; //X3_NIVEL
	{Chr(133) + Chr(128),.T.}	, ; //X3_RESERV
	{'',.T.}	, ; //X3_CHECK
	{'',.T.}	, ; //X3_TRIGGER
	{'',.T.}	, ; //X3_PROPRI
	{'S',.T.}	, ; //X3_BROWSE
	{'A',.T.}	, ; //X3_VISUAL
	{'R',.T.}	, ; //X3_CONTEXT
	{'',.F.}	, ; //X3_OBRIGAT
	{'',.F.}	, ; //X3_VLDUSER
	{'',.T.}	, ; //X3_CBOX
	{'',.T.}	, ; //X3_CBOXSPA
	{'',.T.}	, ; //X3_CBOXENG
	{'',.T.}	, ; //X3_PICTVAR
	{'',.F.}	, ; //X3_WHEN
	{'',.T.}	, ; //X3_INIBRW
	{'',.T.}	, ; //X3_GRPSXG
	{'',.T.}	, ; //X3_FOLDER
	{'',.T.}	, ; //X3_CONDSQL
	{'',.T.}	, ; //X3_CHKSQL
	{'N',.T.}	, ; //X3_IDXSRV
	{'',.T.}	, ; //X3_ORTOGRA
	{'',.T.}	, ; //X3_TELA
	{'1',.T.}	, ; //X3_POSLGT
	{'N',.T.}	, ; //X3_IDXFLD
	{'',.T.}	, ; //X3_AGRUP
	{'N',.T.}	, ; //X3_MODAL
	{'S',.T.}	} ) //X3_PYME

aAdd( aSX3, { ;
	{'D0K',.T.}	, ; //X3_ARQUIVO
	{'05',.T.}	, ; //X3_ORDEM
	{'D0K_FORNEC',.T.}	, ; //X3_CAMPO
	{'C',.T.}	, ; //X3_TIPO
	{6,.T.}		, ; //X3_TAMANHO
	{0,.T.}		, ; //X3_DECIMAL
	{'Fornecedor',.T.}	, ; //X3_TITULO
	{'Proveedor',.T.}	, ; //X3_TITSPA
	{'Supplier',.T.}	, ; //X3_TITENG
	{'Código do Fornecedor',.T.}	, ; //X3_DESCRIC
	{'Codigo del Proveedor',.T.}	, ; //X3_DESCSPA
	{'Supplier Code',.T.}			, ; //X3_DESCENG
	{'@!',.T.}	, ; //X3_PICTURE
	{'',.T.}	, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.}	, ; //X3_USADO
	{'',.T.}	, ; //X3_RELACAO
	{'',.T.}	, ; //X3_F3
	{1,.T.}		, ; //X3_NIVEL
	{Chr(133) + Chr(128),.T.}	, ; //X3_RESERV
	{'',.T.}	, ; //X3_CHECK
	{'',.T.}	, ; //X3_TRIGGER
	{'',.T.}	, ; //X3_PROPRI
	{'S',.T.}	, ; //X3_BROWSE
	{'A',.T.}	, ; //X3_VISUAL
	{'R',.T.}	, ; //X3_CONTEXT
	{'',.F.}	, ; //X3_OBRIGAT
	{'',.F.}	, ; //X3_VLDUSER
	{'',.T.}	, ; //X3_CBOX
	{'',.T.}	, ; //X3_CBOXSPA
	{'',.T.}	, ; //X3_CBOXENG
	{'',.T.}	, ; //X3_PICTVAR
	{'',.F.}	, ; //X3_WHEN
	{'',.T.}	, ; //X3_INIBRW
	{'001',.T.}	, ; //X3_GRPSXG
	{'',.T.}	, ; //X3_FOLDER
	{'',.T.}	, ; //X3_CONDSQL
	{'',.T.}	, ; //X3_CHKSQL
	{'N',.T.}	, ; //X3_IDXSRV
	{'',.T.}	, ; //X3_ORTOGRA
	{'',.T.}	, ; //X3_TELA
	{'1',.T.}	, ; //X3_POSLGT
	{'N',.T.}	, ; //X3_IDXFLD
	{'',.T.}	, ; //X3_AGRUP
	{'N',.T.}	, ; //X3_MODAL
	{'S',.T.}	} ) //X3_PYME

aAdd( aSX3, { ;
	{'D0K',.T.}	, ; //X3_ARQUIVO
	{'06',.T.}	, ; //X3_ORDEM
	{'D0K_LOJA',.T.}	, ; //X3_CAMPO
	{'C',.T.}	, ; //X3_TIPO
	{2,.T.}		, ; //X3_TAMANHO
	{0,.T.}		, ; //X3_DECIMAL
	{'Loja',.T.}	, ; //X3_TITULO
	{'Tienda',.T.}	, ; //X3_TITSPA
	{'Store',.T.}	, ; //X3_TITENG
	{'Loja do Fornecedor',.T.}		, ; //X3_DESCRIC
	{'Tienda del Proveedor',.T.}	, ; //X3_DESCSPA
	{'Supplier Store',.T.}			, ; //X3_DESCENG
	{'@!',.T.}	, ; //X3_PICTURE
	{'',.T.}	, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.}	, ; //X3_USADO
	{'',.T.}	, ; //X3_RELACAO
	{'',.T.}	, ; //X3_F3
	{1,.T.}		, ; //X3_NIVEL
	{Chr(133) + Chr(128),.T.}	, ; //X3_RESERV
	{'',.T.}	, ; //X3_CHECK
	{'',.T.}	, ; //X3_TRIGGER
	{'',.T.}	, ; //X3_PROPRI
	{'S',.T.}	, ; //X3_BROWSE
	{'A',.T.}	, ; //X3_VISUAL
	{'R',.T.}	, ; //X3_CONTEXT
	{'',.F.}	, ; //X3_OBRIGAT
	{'',.F.}	, ; //X3_VLDUSER
	{'',.T.}	, ; //X3_CBOX
	{'',.T.}	, ; //X3_CBOXSPA
	{'',.T.}	, ; //X3_CBOXENG
	{'',.T.}	, ; //X3_PICTVAR
	{'',.F.}	, ; //X3_WHEN
	{'',.T.}	, ; //X3_INIBRW
	{'002',.T.}	, ; //X3_GRPSXG
	{'',.T.}	, ; //X3_FOLDER
	{'',.T.}	, ; //X3_CONDSQL
	{'',.T.}	, ; //X3_CHKSQL
	{'N',.T.}	, ; //X3_IDXSRV
	{'',.T.}	, ; //X3_ORTOGRA
	{'',.T.}	, ; //X3_TELA
	{'1',.T.}	, ; //X3_POSLGT
	{'N',.T.}	, ; //X3_IDXFLD
	{'',.T.}	, ; //X3_AGRUP
	{'N',.T.}	, ; //X3_MODAL
	{'S',.T.}	} ) //X3_PYME

aAdd( aSX3, { ;
	{'D0K',.T.}	, ; //X3_ARQUIVO
	{'07',.T.}	, ; //X3_ORDEM
	{'D0K_ITEM',.T.}	, ; //X3_CAMPO
	{'C',.T.}	, ; //X3_TIPO
	{4,.T.}		, ; //X3_TAMANHO
	{0,.T.}		, ; //X3_DECIMAL
	{'Item NF',.T.}			, ; //X3_TITULO
	{'Item Factura',.T.}	, ; //X3_TITSPA
	{'NF Item',.T.}		, ; //X3_TITENG
	{'Item da Nota Fiscal',.T.}	, ; //X3_DESCRIC
	{'Item de la Factura',.T.}	, ; //X3_DESCSPA
	{'Item of Invoice',.T.}		, ; //X3_DESCENG
	{'@!',.T.}	, ; //X3_PICTURE
	{'.F.',.T.}	, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.}	, ; //X3_USADO
	{'',.T.}	, ; //X3_RELACAO
	{'',.T.}	, ; //X3_F3
	{1,.T.}		, ; //X3_NIVEL
	{Chr(134) + Chr(128),.T.}	, ; //X3_RESERV
	{'',.T.}	, ; //X3_CHECK
	{'',.T.}	, ; //X3_TRIGGER
	{'',.T.}	, ; //X3_PROPRI
	{'N',.T.}	, ; //X3_BROWSE
	{'V',.T.}	, ; //X3_VISUAL
	{'',.T.}	, ; //X3_CONTEXT
	{'',.F.}	, ; //X3_OBRIGAT
	{'',.F.}	, ; //X3_VLDUSER
	{'',.T.}	, ; //X3_CBOX
	{'',.T.}	, ; //X3_CBOXSPA
	{'',.T.}	, ; //X3_CBOXENG
	{'',.T.}	, ; //X3_PICTVAR
	{'',.F.}	, ; //X3_WHEN
	{'',.T.}	, ; //X3_INIBRW
	{'',.T.}	, ; //X3_GRPSXG
	{'',.T.}	, ; //X3_FOLDER
	{'',.T.}	, ; //X3_CONDSQL
	{'',.T.}	, ; //X3_CHKSQL
	{'N',.T.}	, ; //X3_IDXSRV
	{'N',.T.}	, ; //X3_ORTOGRA
	{'',.T.}	, ; //X3_TELA
	{'1',.T.}	, ; //X3_POSLGT
	{'N',.T.}	, ; //X3_IDXFLD
	{'',.T.}	, ; //X3_AGRUP
	{'N',.T.}	, ; //X3_MODAL
	{'S',.T.}	} ) //X3_PYME

aAdd( aSX3, { ;
	{'D0K',.T.}	, ; //X3_ARQUIVO
	{'08',.T.}	, ; //X3_ORDEM
	{'D0K_LOCAL',.T.}	, ; //X3_CAMPO
	{'C',.T.}	, ; //X3_TIPO
	{2,.T.}		, ; //X3_TAMANHO
	{0,.T.}		, ; //X3_DECIMAL
	{'Armazem',.T.}		, ; //X3_TITULO
	{'Deposito',.T.}	, ; //X3_TITSPA
	{'Warehouse',.T.}	, ; //X3_TITENG
	{'Codigo do Armazem',.T.}	, ; //X3_DESCRIC
	{'Codigo del Deposito',.T.}	, ; //X3_DESCSPA
	{'Warehouse',.T.}	, ; //X3_DESCENG
	{'@!',.T.}			, ; //X3_PICTURE
	{'ExistCpo("NNR") .And. A100Local()',.T.}	, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.}	, ; //X3_USADO
	{'',.T.}	, ; //X3_RELACAO
	{'NNR',.T.}	, ; //X3_F3
	{1,.T.}		, ; //X3_NIVEL
	{Chr(131) + Chr(128),.T.}	, ; //X3_RESERV
	{'',.T.}	, ; //X3_CHECK
	{'',.T.}	, ; //X3_TRIGGER
	{'',.T.}	, ; //X3_PROPRI
	{'N',.T.}	, ; //X3_BROWSE
	{'',.T.}	, ; //X3_VISUAL
	{'',.T.}	, ; //X3_CONTEXT
	{'',.F.}	, ; //X3_OBRIGAT
	{'',.F.}	, ; //X3_VLDUSER
	{'',.T.}	, ; //X3_CBOX
	{'',.T.}	, ; //X3_CBOXSPA
	{'',.T.}	, ; //X3_CBOXENG
	{'',.T.}	, ; //X3_PICTVAR
	{'',.F.}	, ; //X3_WHEN
	{'',.T.}	, ; //X3_INIBRW
	{'024',.T.}	, ; //X3_GRPSXG
	{'',.T.}	, ; //X3_FOLDER
	{'',.T.}	, ; //X3_CONDSQL
	{'',.T.}	, ; //X3_CHKSQL
	{'N',.T.}	, ; //X3_IDXSRV
	{'N',.T.}	, ; //X3_ORTOGRA
	{'',.T.}	, ; //X3_TELA
	{'1',.T.}	, ; //X3_POSLGT
	{'N',.T.}	, ; //X3_IDXFLD
	{'',.T.}	, ; //X3_AGRUP
	{'N',.T.}	, ; //X3_MODAL
	{'S',.T.}	} ) //X3_PYME

aAdd( aSX3, { ;
	{'D0K',.T.}	, ; //X3_ARQUIVO
	{'09',.T.}	, ; //X3_ORDEM
	{'D0K_PROD',.T.}	, ; //X3_CAMPO
	{'C',.T.}	, ; //X3_TIPO
	{15,.T.}	, ; //X3_TAMANHO
	{0,.T.}		, ; //X3_DECIMAL
	{'Produto',.T.}		, ; //X3_TITULO
	{'Producto',.T.}	, ; //X3_TITSPA
	{'Product',.T.}		, ; //X3_TITENG
	{'Código do Produto',.T.}	, ; //X3_DESCRIC
	{'Codigo del Producto',.T.}	, ; //X3_DESCSPA
	{'Product Code',.T.}	, ; //X3_DESCENG
	{'@!',.T.}	, ; //X3_PICTURE
	{'',.T.}	, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.}	, ; //X3_USADO
	{'',.T.}	, ; //X3_RELACAO
	{'',.T.}	, ; //X3_F3
	{1,.T.}		, ; //X3_NIVEL
	{Chr(133) + Chr(128),.T.}	, ; //X3_RESERV
	{'',.T.}	, ; //X3_CHECK
	{'',.T.}	, ; //X3_TRIGGER
	{'',.T.}	, ; //X3_PROPRI
	{'S',.T.}	, ; //X3_BROWSE
	{'A',.T.}	, ; //X3_VISUAL
	{'R',.T.}	, ; //X3_CONTEXT
	{'',.F.}	, ; //X3_OBRIGAT
	{'',.F.}	, ; //X3_VLDUSER
	{'',.T.}	, ; //X3_CBOX
	{'',.T.}	, ; //X3_CBOXSPA
	{'',.T.}	, ; //X3_CBOXENG
	{'',.T.}	, ; //X3_PICTVAR
	{'',.F.}	, ; //X3_WHEN
	{'',.T.}	, ; //X3_INIBRW
	{'030',.T.}	, ; //X3_GRPSXG
	{'',.T.}	, ; //X3_FOLDER
	{'',.T.}	, ; //X3_CONDSQL
	{'',.T.}	, ; //X3_CHKSQL
	{'N',.T.}	, ; //X3_IDXSRV
	{'',.T.}	, ; //X3_ORTOGRA
	{'',.T.}	, ; //X3_TELA
	{'1',.T.}	, ; //X3_POSLGT
	{'N',.T.}	, ; //X3_IDXFLD
	{'',.T.}	, ; //X3_AGRUP
	{'N',.T.}	, ; //X3_MODAL
	{'S',.T.}	} ) //X3_PYME

aAdd( aSX3, { ;
	{'D0K',.T.}	, ; //X3_ARQUIVO
	{'10',.T.}	, ; //X3_ORDEM
	{'D0K_LOTE',.T.}	, ; //X3_CAMPO
	{'C',.T.}	, ; //X3_TIPO
	{10,.T.}	, ; //X3_TAMANHO
	{0,.T.}		, ; //X3_DECIMAL
	{'Lote',.T.}	, ; //X3_TITULO
	{'Lote',.T.}	, ; //X3_TITSPA
	{'Lot',.T.}		, ; //X3_TITENG
	{'Número do Lote',.T.}	, ; //X3_DESCRIC
	{'Numero de Lote',.T.}	, ; //X3_DESCSPA
	{'Lot Number',.T.}		, ; //X3_DESCENG
	{'',.T.}	, ; //X3_PICTURE
	{'',.T.}	, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.}	, ; //X3_USADO
	{'',.T.}	, ; //X3_RELACAO
	{'',.T.}	, ; //X3_F3
	{1,.T.}		, ; //X3_NIVEL
	{Chr(132) + Chr(128),.T.}	, ; //X3_RESERV
	{'',.T.}	, ; //X3_CHECK
	{'',.T.}	, ; //X3_TRIGGER
	{'',.T.}	, ; //X3_PROPRI
	{'S',.T.}	, ; //X3_BROWSE
	{'A',.T.}	, ; //X3_VISUAL
	{'R',.T.}	, ; //X3_CONTEXT
	{'',.F.}	, ; //X3_OBRIGAT
	{'',.F.}	, ; //X3_VLDUSER
	{'',.T.}	, ; //X3_CBOX
	{'',.T.}	, ; //X3_CBOXSPA
	{'',.T.}	, ; //X3_CBOXENG
	{'',.T.}	, ; //X3_PICTVAR
	{'',.F.}	, ; //X3_WHEN
	{'',.T.}	, ; //X3_INIBRW
	{'068',.T.}	, ; //X3_GRPSXG
	{'',.T.}	, ; //X3_FOLDER
	{'',.T.}	, ; //X3_CONDSQL
	{'',.T.}	, ; //X3_CHKSQL
	{'N',.T.}	, ; //X3_IDXSRV
	{'',.T.}	, ; //X3_ORTOGRA
	{'',.T.}	, ; //X3_TELA
	{'1',.T.}	, ; //X3_POSLGT
	{'N',.T.}	, ; //X3_IDXFLD
	{'',.T.}	, ; //X3_AGRUP
	{'N',.T.}	, ; //X3_MODAL
	{'S',.T.}	} ) //X3_PYME

aAdd( aSX3, { ;
	{'D0K',.T.}	, ; //X3_ARQUIVO
	{'11',.T.}	, ; //X3_ORDEM
	{'D0K_SUBLOT',.T.}	, ; //X3_CAMPO
	{'C',.T.}	, ; //X3_TIPO
	{6,.T.}		, ; //X3_TAMANHO
	{0,.T.}		, ; //X3_DECIMAL
	{'Sub-Lote',.T.}	, ; //X3_TITULO
	{'Sublote',.T.}		, ; //X3_TITSPA
	{'Sub-Lot',.T.}		, ; //X3_TITENG
	{'Número do sub-lote',.T.}	, ; //X3_DESCRIC
	{'Numero de sublote',.T.}	, ; //X3_DESCSPA
	{'Sub-lot number',.T.}		, ; //X3_DESCENG
	{'@!',.T.}	, ; //X3_PICTURE
	{'',.T.}	, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.}	, ; //X3_USADO
	{'',.T.}	, ; //X3_RELACAO
	{'',.T.}	, ; //X3_F3
	{1,.T.}		, ; //X3_NIVEL
	{Chr(132) + Chr(128),.T.}	, ; //X3_RESERV
	{'',.T.}	, ; //X3_CHECK
	{'',.T.}	, ; //X3_TRIGGER
	{'',.T.}	, ; //X3_PROPRI
	{'S',.T.}	, ; //X3_BROWSE
	{'A',.T.}	, ; //X3_VISUAL
	{'R',.T.}	, ; //X3_CONTEXT
	{'',.F.}	, ; //X3_OBRIGAT
	{'',.F.}	, ; //X3_VLDUSER
	{'',.T.}	, ; //X3_CBOX
	{'',.T.}	, ; //X3_CBOXSPA
	{'',.T.}	, ; //X3_CBOXENG
	{'',.T.}	, ; //X3_PICTVAR
	{'',.F.}	, ; //X3_WHEN
	{'',.T.}	, ; //X3_INIBRW
	{'',.T.}	, ; //X3_GRPSXG
	{'',.T.}	, ; //X3_FOLDER
	{'',.T.}	, ; //X3_CONDSQL
	{'',.T.}	, ; //X3_CHKSQL
	{'N',.T.}	, ; //X3_IDXSRV
	{'',.T.}	, ; //X3_ORTOGRA
	{'',.T.}	, ; //X3_TELA
	{'1',.T.}	, ; //X3_POSLGT
	{'N',.T.}	, ; //X3_IDXFLD
	{'',.T.}	, ; //X3_AGRUP
	{'N',.T.}	, ; //X3_MODAL
	{'S',.T.}	} ) //X3_PYME

aAdd( aSX3, { ;
	{'D0K',.T.}	, ; //X3_ARQUIVO
	{'12',.T.}	, ; //X3_ORDEM
	{'D0K_QUANT',.T.}	, ; //X3_CAMPO
	{'N',.T.}	, ; //X3_TIPO
	{11,.T.}	, ; //X3_TAMANHO
	{2,.T.}		, ; //X3_DECIMAL
	{'Quantidade  ',.T.}	, ; //X3_TITULO
	{'Cantidad    ',.T.}	, ; //X3_TITSPA
	{'Quantity    ',.T.}	, ; //X3_TITENG
	{'Quantidade do Produto    ',.T.}	, ; //X3_DESCRIC
	{'Cantidad del Producto    ',.T.}	, ; //X3_DESCSPA
	{'Product Quantity         ',.T.}	, ; //X3_DESCENG
	{'@E 99,999,999.99',.T.}	, ; //X3_PICTURE
	{'',.T.}	, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.}	, ; //X3_USADO
	{'',.T.}	, ; //X3_RELACAO
	{'',.T.}	, ; //X3_F3
	{1,.T.}		, ; //X3_NIVEL
	{Chr(133) + Chr(128),.T.}	, ; //X3_RESERV
	{'',.T.}	, ; //X3_CHECK
	{'',.T.}	, ; //X3_TRIGGER
	{'',.T.}	, ; //X3_PROPRI
	{'S',.T.}	, ; //X3_BROWSE
	{'A',.T.}	, ; //X3_VISUAL
	{'R',.T.}	, ; //X3_CONTEXT
	{'',.F.}	, ; //X3_OBRIGAT
	{'',.F.}	, ; //X3_VLDUSER
	{'',.T.}	, ; //X3_CBOX
	{'',.T.}	, ; //X3_CBOXSPA
	{'',.T.}	, ; //X3_CBOXENG
	{'',.T.}	, ; //X3_PICTVAR
	{'',.F.}	, ; //X3_WHEN
	{'',.T.}	, ; //X3_INIBRW
	{'',.T.}	, ; //X3_GRPSXG
	{'',.T.}	, ; //X3_FOLDER
	{'',.T.}	, ; //X3_CONDSQL
	{'',.T.}	, ; //X3_CHKSQL
	{'N',.T.}	, ; //X3_IDXSRV
	{'',.T.}	, ; //X3_ORTOGRA
	{'',.T.}	, ; //X3_TELA
	{'1',.T.}	, ; //X3_POSLGT
	{'N',.T.}	, ; //X3_IDXFLD
	{'',.T.}	, ; //X3_AGRUP
	{'N',.T.}	, ; //X3_MODAL
	{'S',.T.} 	} ) //X3_PYME
		
Return