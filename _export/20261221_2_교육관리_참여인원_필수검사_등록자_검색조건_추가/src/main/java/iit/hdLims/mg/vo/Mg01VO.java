package iit.hdLims.mg.vo;

import java.util.List;

import iit.hdLims.cm.vo.CommonVO;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
@JsonIgnoreProperties(ignoreUnknown=true)
public class Mg01VO extends CommonVO {
    private String userCd, rsfcSeq, rsfcCd, chrgPriYn, chrgDepYn, rsfcNm           ;
    private String rgst1No, rqst2No, content, lstApprNm, rsfcDoc, chngId, chngDate ;
    private String rsfc, testRealm, termTx, needLrn, sumry, tkawyState, apprId ;
    private String crqfSeq, crqfNm, crtfDt, fileId, fileId2 ;
    private String careSeq, careNm, chrgJob ;
    private String rsfcSe, acad, major, joincDt, brtdDt, crtfcNo, sexMw;
    private String cmskIdx, beginDt, endDt, inexIe, inexIe2, subject, extrInstNm, testItemNm, testRst ;
    private String edminIdx, mngtInstNm, edcPlace, edcObj, aplp;
    private String positionname, deptname, code, codeName ;
    private String createId, edmnIdx, datepicker1, datepicker2, apprName, apprUserId, rtnReas, substId, userNm, userId  ;
    private String prosState2, apprSeq, apprNo, prosState, outYn, today;
    private String rsfc1, rsfc2, rsfc3, rsfc4, rsfc5, rsfc6, rsfc7, rsfc8, rsfc9, rsfc10, rsfc11, rsfc1a, rsfc2a, vrscNm;
    private String rsfc01Cd, rsfc02Cd, rsfc03Cd, rsfc04Cd, rsfc05Cd, rsfc07Cd, rsfc09Cd ;
    private String rsfc01, rsfc02, rsfc03, rsfc04, rsfc05, rsfc07, rsfc09, tranYn ;
    private String rsfc12,rsfc13,rsfc14,rsfc15,rsfc16,rsfc17,rsfc18,rsfc19,rsfc20,rsfc21,rsfc22,rsfc23,rsfc24,rsfc25,rsfc26,rsfc27,rsfc28,rsfc29,rsfc30;
    private String rsfc31,rsfc32,rsfc33,rsfc34,rsfc35,rsfc36,rsfc37,rsfc38,rsfc39,rsfc40,rsfc41,rsfc42,rsfc43,rsfc44,rsfc45,rsfc46,rsfc47,rsfc48;
    private String rsfc06Cd,rsfc08Cd,rsfc010Cd,rsfc011Cd,rsfc012Cd,rsfc013Cd,rsfc014Cd;
    private String rsfc06,rsfc08,rsfc010,rsfc011,rsfc012,rsfc013,rsfc014,cfDt,cfNo,docSeq,rsfc01_1,rsfc01Cd_1,rsfc04_1,rsfc04Cd_1,rsfc01z,rsfc01Cdz,rsfc04z,rsfc04Cdz;
    private String auditYn;
    private String chngNm; // 등록자명 검색 조건 (교육 목록)


	/**
	 * @return the tranYn
	 */
	public String getTranYn() {
		return tranYn;
	}
	/**
	 * @param tranYn the tranYn to set
	 */
	public void setTranYn(String tranYn) {
		this.tranYn = tranYn;
	}
	private List<Mg01VO> addGridData01 	;
    private List<Mg01VO> updateGridData01 	;
    private List<Mg01VO> delGridData01 	;

    private List<Mg01VO> addGridData02 	;
    private List<Mg01VO> updateGridData02 	;
    private List<Mg01VO> delGridData02 	;

    private List<Mg01VO> addGridData03 	;
    private List<Mg01VO> updateGridData03 	;
    private List<Mg01VO> delGridData03 	;

    private List<Mg01VO> gridData 	;


	/**
	 * @return the rsfc01
	 */
	public String getRsfc01() {
		return rsfc01;
	}
	/**
	 * @param rsfc01 the rsfc01 to set
	 */
	public void setRsfc01(String rsfc01) {
		this.rsfc01 = rsfc01;
	}
	/**
	 * @return the rsfc02
	 */
	public String getRsfc02() {
		return rsfc02;
	}
	/**
	 * @param rsfc02 the rsfc02 to set
	 */
	public void setRsfc02(String rsfc02) {
		this.rsfc02 = rsfc02;
	}
	/**
	 * @return the rsfc03
	 */
	public String getRsfc03() {
		return rsfc03;
	}
	/**
	 * @param rsfc03 the rsfc03 to set
	 */
	public void setRsfc03(String rsfc03) {
		this.rsfc03 = rsfc03;
	}
	/**
	 * @return the rsfc04
	 */
	public String getRsfc04() {
		return rsfc04;
	}
	/**
	 * @param rsfc04 the rsfc04 to set
	 */
	public void setRsfc04(String rsfc04) {
		this.rsfc04 = rsfc04;
	}
	/**
	 * @return the rsfc05
	 */
	public String getRsfc05() {
		return rsfc05;
	}
	/**
	 * @param rsfc05 the rsfc05 to set
	 */
	public void setRsfc05(String rsfc05) {
		this.rsfc05 = rsfc05;
	}
	/**
	 * @return the rsfc07
	 */
	public String getRsfc07() {
		return rsfc07;
	}
	/**
	 * @param rsfc07 the rsfc07 to set
	 */
	public void setRsfc07(String rsfc07) {
		this.rsfc07 = rsfc07;
	}
	/**
	 * @return the rsfc09
	 */
	public String getRsfc09() {
		return rsfc09;
	}
	/**
	 * @param rsfc09 the rsfc09 to set
	 */
	public void setRsfc09(String rsfc09) {
		this.rsfc09 = rsfc09;
	}
	/**
	 * @return the rsfc01Cd
	 */
	public String getRsfc01Cd() {
		return rsfc01Cd;
	}
	/**
	 * @param rsfc01Cd the rsfc01Cd to set
	 */
	public void setRsfc01Cd(String rsfc01Cd) {
		this.rsfc01Cd = rsfc01Cd;
	}
	/**
	 * @return the rsfc02Cd
	 */
	public String getRsfc02Cd() {
		return rsfc02Cd;
	}
	/**
	 * @param rsfc02Cd the rsfc02Cd to set
	 */
	public void setRsfc02Cd(String rsfc02Cd) {
		this.rsfc02Cd = rsfc02Cd;
	}
	/**
	 * @return the rsfc03Cd
	 */
	public String getRsfc03Cd() {
		return rsfc03Cd;
	}
	/**
	 * @param rsfc03Cd the rsfc03Cd to set
	 */
	public void setRsfc03Cd(String rsfc03Cd) {
		this.rsfc03Cd = rsfc03Cd;
	}
	/**
	 * @return the rsfc04Cd
	 */
	public String getRsfc04Cd() {
		return rsfc04Cd;
	}
	/**
	 * @param rsfc04Cd the rsfc04Cd to set
	 */
	public void setRsfc04Cd(String rsfc04Cd) {
		this.rsfc04Cd = rsfc04Cd;
	}
	/**
	 * @return the rsfc05Cd
	 */
	public String getRsfc05Cd() {
		return rsfc05Cd;
	}
	/**
	 * @param rsfc05Cd the rsfc05Cd to set
	 */
	public void setRsfc05Cd(String rsfc05Cd) {
		this.rsfc05Cd = rsfc05Cd;
	}
	/**
	 * @return the rsfc07Cd
	 */
	public String getRsfc07Cd() {
		return rsfc07Cd;
	}
	/**
	 * @param rsfc07Cd the rsfc07Cd to set
	 */
	public void setRsfc07Cd(String rsfc07Cd) {
		this.rsfc07Cd = rsfc07Cd;
	}
	/**
	 * @return the rsfc09Cd
	 */
	public String getRsfc09Cd() {
		return rsfc09Cd;
	}
	/**
	 * @param rsfc09Cd the rsfc09Cd to set
	 */
	public void setRsfc09Cd(String rsfc09Cd) {
		this.rsfc09Cd = rsfc09Cd;
	}
	/**
	 * @return the vrscNm
	 */
	public String getVrscNm() {
		return vrscNm;
	}
	/**
	 * @param vrscNm the vrscNm to set
	 */
	public void setVrscNm(String vrscNm) {
		this.vrscNm = vrscNm;
	}
	/**
	 * @return the rsfc1a
	 */
	public String getRsfc1a() {
		return rsfc1a;
	}
	/**
	 * @param rsfc1a the rsfc1a to set
	 */
	public void setRsfc1a(String rsfc1a) {
		this.rsfc1a = rsfc1a;
	}
	/**
	 * @return the rsfc2a
	 */
	public String getRsfc2a() {
		return rsfc2a;
	}
	/**
	 * @param rsfc2a the rsfc2a to set
	 */
	public void setRsfc2a(String rsfc2a) {
		this.rsfc2a = rsfc2a;
	}
	/**
	 * @return the rsfc1
	 */
	public String getRsfc1() {
		return rsfc1;
	}
	/**
	 * @param rsfc1 the rsfc1 to set
	 */
	public void setRsfc1(String rsfc1) {
		this.rsfc1 = rsfc1;
	}
	/**
	 * @return the rsfc2
	 */
	public String getRsfc2() {
		return rsfc2;
	}
	/**
	 * @param rsfc2 the rsfc2 to set
	 */
	public void setRsfc2(String rsfc2) {
		this.rsfc2 = rsfc2;
	}
	/**
	 * @return the rsfc3
	 */
	public String getRsfc3() {
		return rsfc3;
	}
	/**
	 * @param rsfc3 the rsfc3 to set
	 */
	public void setRsfc3(String rsfc3) {
		this.rsfc3 = rsfc3;
	}
	/**
	 * @return the rsfc4
	 */
	public String getRsfc4() {
		return rsfc4;
	}
	/**
	 * @param rsfc4 the rsfc4 to set
	 */
	public void setRsfc4(String rsfc4) {
		this.rsfc4 = rsfc4;
	}
	/**
	 * @return the rsfc5
	 */
	public String getRsfc5() {
		return rsfc5;
	}
	/**
	 * @param rsfc5 the rsfc5 to set
	 */
	public void setRsfc5(String rsfc5) {
		this.rsfc5 = rsfc5;
	}
	/**
	 * @return the rsfc6
	 */
	public String getRsfc6() {
		return rsfc6;
	}
	/**
	 * @param rsfc6 the rsfc6 to set
	 */
	public void setRsfc6(String rsfc6) {
		this.rsfc6 = rsfc6;
	}
	/**
	 * @return the rsfc7
	 */
	public String getRsfc7() {
		return rsfc7;
	}
	/**
	 * @param rsfc7 the rsfc7 to set
	 */
	public void setRsfc7(String rsfc7) {
		this.rsfc7 = rsfc7;
	}
	/**
	 * @return the rsfc8
	 */
	public String getRsfc8() {
		return rsfc8;
	}
	/**
	 * @param rsfc8 the rsfc8 to set
	 */
	public void setRsfc8(String rsfc8) {
		this.rsfc8 = rsfc8;
	}
	/**
	 * @return the rsfc9
	 */
	public String getRsfc9() {
		return rsfc9;
	}
	/**
	 * @param rsfc9 the rsfc9 to set
	 */
	public void setRsfc9(String rsfc9) {
		this.rsfc9 = rsfc9;
	}
	/**
	 * @return the rsfc10
	 */
	public String getRsfc10() {
		return rsfc10;
	}
	/**
	 * @param rsfc10 the rsfc10 to set
	 */
	public void setRsfc10(String rsfc10) {
		this.rsfc10 = rsfc10;
	}
	/**
	 * @return the rsfc11
	 */
	public String getRsfc11() {
		return rsfc11;
	}
	/**
	 * @param rsfc11 the rsfc11 to set
	 */
	public void setRsfc11(String rsfc11) {
		this.rsfc11 = rsfc11;
	}
	/**
	 * @return the today
	 */
	public String getToday() {
		return today;
	}
	/**
	 * @param today the today to set
	 */
	public void setToday(String today) {
		this.today = today;
	}
	/**
	 * @return the userId
	 */
	public String getUserId() {
		return userId;
	}
	/**
	 * @param userId the userId to set
	 */
	public void setUserId(String userId) {
		this.userId = userId;
	}
	/**
	 * @return the outYn
	 */
	public String getOutYn() {
		return outYn;
	}
	/**
	 * @param outYn the outYn to set
	 */
	public void setOutYn(String outYn) {
		this.outYn = outYn;
	}
	/**
	 * @return the prosState
	 */
	public String getProsState() {
		return prosState;
	}
	/**
	 * @param prosState the prosState to set
	 */
	public void setProsState(String prosState) {
		this.prosState = prosState;
	}
	/**
	 * @return the prosState2
	 */
	public String getProsState2() {
		return prosState2;
	}
	/**
	 * @param prosState2 the prosState2 to set
	 */
	public void setProsState2(String prosState2) {
		this.prosState2 = prosState2;
	}
	/**
	 * @return the apprSeq
	 */
	public String getApprSeq() {
		return apprSeq;
	}
	/**
	 * @param apprSeq the apprSeq to set
	 */
	public void setApprSeq(String apprSeq) {
		this.apprSeq = apprSeq;
	}
	/**
	 * @return the apprNo
	 */
	public String getApprNo() {
		return apprNo;
	}
	/**
	 * @param apprNo the apprNo to set
	 */
	public void setApprNo(String apprNo) {
		this.apprNo = apprNo;
	}
	/**
	 * @return the userNm
	 */
	public String getUserNm() {
		return userNm;
	}
	/**
	 * @param userNm the userNm to set
	 */
	public void setUserNm(String userNm) {
		this.userNm = userNm;
	}
	/**
	 * @return the substId
	 */
	public String getSubstId() {
		return substId;
	}
	/**
	 * @param substId the substId to set
	 */
	public void setSubstId(String substId) {
		this.substId = substId;
	}
	/**
	 * @return the rtnReas
	 */
	public String getRtnReas() {
		return rtnReas;
	}
	/**
	 * @param rtnReas the rtnReas to set
	 */
	public void setRtnReas(String rtnReas) {
		this.rtnReas = rtnReas;
	}
	/**
	 * @return the gridData
	 */
	public List<Mg01VO> getGridData() {
		return gridData;
	}
	/**
	 * @param gridData the gridData to set
	 */
	public void setGridData(List<Mg01VO> gridData) {
		this.gridData = gridData;
	}
	/**
	 * @return the apprUserId
	 */
	public String getApprUserId() {
		return apprUserId;
	}
	/**
	 * @param apprUserId the apprUserId to set
	 */
	public void setApprUserId(String apprUserId) {
		this.apprUserId = apprUserId;
	}
	/**
	 * @return the codeName
	 */
	public String getCodeName() {
		return codeName;
	}
	/**
	 * @param codeName the codeName to set
	 */
	public void setCodeName(String codeName) {
		this.codeName = codeName;
	}
	/**
	 * @return the apprName
	 */
	public String getApprName() {
		return apprName;
	}
	/**
	 * @param apprName the apprName to set
	 */
	public void setApprName(String apprName) {
		this.apprName = apprName;
	}
	/**
	 * @return the datepicker1
	 */
	public String getDatepicker1() {
		return datepicker1;
	}
	/**
	 * @param datepicker1 the datepicker1 to set
	 */
	public void setDatepicker1(String datepicker1) {
		this.datepicker1 = datepicker1;
	}
	/**
	 * @return the datepicker2
	 */
	public String getDatepicker2() {
		return datepicker2;
	}
	/**
	 * @param datepicker2 the datepicker2 to set
	 */
	public void setDatepicker2(String datepicker2) {
		this.datepicker2 = datepicker2;
	}
	/**
	 * @return the edmnIdx
	 */
	public String getEdmnIdx() {
		return edmnIdx;
	}
	/**
	 * @param edmnIdx the edmnIdx to set
	 */
	public void setEdmnIdx(String edmnIdx) {
		this.edmnIdx = edmnIdx;
	}
	/**
	 * @return the addGridData03
	 */
	public List<Mg01VO> getAddGridData03() {
		return addGridData03;
	}
	/**
	 * @param addGridData03 the addGridData03 to set
	 */
	public void setAddGridData03(List<Mg01VO> addGridData03) {
		this.addGridData03 = addGridData03;
	}
	/**
	 * @return the updateGridData03
	 */
	public List<Mg01VO> getUpdateGridData03() {
		return updateGridData03;
	}
	/**
	 * @param updateGridData03 the updateGridData03 to set
	 */
	public void setUpdateGridData03(List<Mg01VO> updateGridData03) {
		this.updateGridData03 = updateGridData03;
	}
	/**
	 * @return the delGridData03
	 */
	public List<Mg01VO> getDelGridData03() {
		return delGridData03;
	}
	/**
	 * @param delGridData03 the delGridData03 to set
	 */
	public void setDelGridData03(List<Mg01VO> delGridData03) {
		this.delGridData03 = delGridData03;
	}
	/**
	 * @return the fileId2
	 */
	public String getFileId2() {
		return fileId2;
	}
	/**
	 * @param fileId2 the fileId2 to set
	 */
	public void setFileId2(String fileId2) {
		this.fileId2 = fileId2;
	}
	/**
	 * @return the addGridData02
	 */
	public List<Mg01VO> getAddGridData02() {
		return addGridData02;
	}
	/**
	 * @param addGridData02 the addGridData02 to set
	 */
	public void setAddGridData02(List<Mg01VO> addGridData02) {
		this.addGridData02 = addGridData02;
	}
	/**
	 * @return the updateGridData02
	 */
	public List<Mg01VO> getUpdateGridData02() {
		return updateGridData02;
	}
	/**
	 * @param updateGridData02 the updateGridData02 to set
	 */
	public void setUpdateGridData02(List<Mg01VO> updateGridData02) {
		this.updateGridData02 = updateGridData02;
	}
	/**
	 * @return the delGridData02
	 */
	public List<Mg01VO> getDelGridData02() {
		return delGridData02;
	}
	/**
	 * @param delGridData02 the delGridData02 to set
	 */
	public void setDelGridData02(List<Mg01VO> delGridData02) {
		this.delGridData02 = delGridData02;
	}
	/**
	 * @return the createId
	 */
	public String getCreateId() {
		return createId;
	}
	/**
	 * @param createId the createId to set
	 */
	public void setCreateId(String createId) {
		this.createId = createId;
	}
	/**
	 * @return the addGridData01
	 */
	public List<Mg01VO> getAddGridData01() {
		return addGridData01;
	}
	/**
	 * @param addGridData01 the addGridData01 to set
	 */
	public void setAddGridData01(List<Mg01VO> addGridData01) {
		this.addGridData01 = addGridData01;
	}
	/**
	 * @return the updateGridData01
	 */
	public List<Mg01VO> getUpdateGridData01() {
		return updateGridData01;
	}
	/**
	 * @param updateGridData01 the updateGridData01 to set
	 */
	public void setUpdateGridData01(List<Mg01VO> updateGridData01) {
		this.updateGridData01 = updateGridData01;
	}
	/**
	 * @return the delGridData01
	 */
	public List<Mg01VO> getDelGridData01() {
		return delGridData01;
	}
	/**
	 * @param delGridData01 the delGridData01 to set
	 */
	public void setDelGridData01(List<Mg01VO> delGridData01) {
		this.delGridData01 = delGridData01;
	}
	/**
	 * @return the code
	 */
	public String getCode() {
		return code;
	}
	/**
	 * @param code the code to set
	 */
	public void setCode(String code) {
		this.code = code;
	}
	/**
	 * @return the userCd
	 */
	public String getUserCd() {
		return userCd;
	}
	/**
	 * @param userCd the userCd to set
	 */
	public void setUserCd(String userCd) {
		this.userCd = userCd;
	}
	/**
	 * @return the rsfcSeq
	 */
	public String getRsfcSeq() {
		return rsfcSeq;
	}
	/**
	 * @param rsfcSeq the rsfcSeq to set
	 */
	public void setRsfcSeq(String rsfcSeq) {
		this.rsfcSeq = rsfcSeq;
	}
	/**
	 * @return the rsfcCd
	 */
	public String getRsfcCd() {
		return rsfcCd;
	}
	/**
	 * @param rsfcCd the rsfcCd to set
	 */
	public void setRsfcCd(String rsfcCd) {
		this.rsfcCd = rsfcCd;
	}
	/**
	 * @return the chrgPriYn
	 */
	public String getChrgPriYn() {
		return chrgPriYn;
	}
	/**
	 * @param chrgPriYn the chrgPriYn to set
	 */
	public void setChrgPriYn(String chrgPriYn) {
		this.chrgPriYn = chrgPriYn;
	}
	/**
	 * @return the chrgDepYn
	 */
	public String getChrgDepYn() {
		return chrgDepYn;
	}
	/**
	 * @param chrgDepYn the chrgDepYn to set
	 */
	public void setChrgDepYn(String chrgDepYn) {
		this.chrgDepYn = chrgDepYn;
	}
	/**
	 * @return the rsfcNm
	 */
	public String getRsfcNm() {
		return rsfcNm;
	}
	/**
	 * @param rsfcNm the rsfcNm to set
	 */
	public void setRsfcNm(String rsfcNm) {
		this.rsfcNm = rsfcNm;
	}
	/**
	 * @return the rgst1No
	 */
	public String getRgst1No() {
		return rgst1No;
	}
	/**
	 * @param rgst1No the rgst1No to set
	 */
	public void setRgst1No(String rgst1No) {
		this.rgst1No = rgst1No;
	}
	/**
	 * @return the rqst2No
	 */
	public String getRqst2No() {
		return rqst2No;
	}
	/**
	 * @param rqst2No the rqst2No to set
	 */
	public void setRqst2No(String rqst2No) {
		this.rqst2No = rqst2No;
	}
	/**
	 * @return the content
	 */
	public String getContent() {
		return content;
	}
	/**
	 * @param content the content to set
	 */
	public void setContent(String content) {
		this.content = content;
	}
	/**
	 * @return the lstApprNm
	 */
	public String getLstApprNm() {
		return lstApprNm;
	}
	/**
	 * @param lstApprNm the lstApprNm to set
	 */
	public void setLstApprNm(String lstApprNm) {
		this.lstApprNm = lstApprNm;
	}
	/**
	 * @return the rsfcDoc
	 */
	public String getRsfcDoc() {
		return rsfcDoc;
	}
	/**
	 * @param rsfcDoc the rsfcDoc to set
	 */
	public void setRsfcDoc(String rsfcDoc) {
		this.rsfcDoc = rsfcDoc;
	}
	/**
	 * @return the chngId
	 */
	public String getChngId() {
		return chngId;
	}
	/**
	 * @param chngId the chngId to set
	 */
	public void setChngId(String chngId) {
		this.chngId = chngId;
	}
	/**
	 * @return the chngDate
	 */
	public String getChngDate() {
		return chngDate;
	}
	/**
	 * @param chngDate the chngDate to set
	 */
	public void setChngDate(String chngDate) {
		this.chngDate = chngDate;
	}
	/**
	 * @return the rsfc
	 */
	public String getRsfc() {
		return rsfc;
	}
	/**
	 * @param rsfc the rsfc to set
	 */
	public void setRsfc(String rsfc) {
		this.rsfc = rsfc;
	}
	/**
	 * @return the testRealm
	 */
	public String getTestRealm() {
		return testRealm;
	}
	/**
	 * @param testRealm the testRealm to set
	 */
	public void setTestRealm(String testRealm) {
		this.testRealm = testRealm;
	}
	/**
	 * @return the termTx
	 */
	public String getTermTx() {
		return termTx;
	}
	/**
	 * @param termTx the termTx to set
	 */
	public void setTermTx(String termTx) {
		this.termTx = termTx;
	}
	/**
	 * @return the needLrn
	 */
	public String getNeedLrn() {
		return needLrn;
	}
	/**
	 * @param needLrn the needLrn to set
	 */
	public void setNeedLrn(String needLrn) {
		this.needLrn = needLrn;
	}
	/**
	 * @return the sumry
	 */
	public String getSumry() {
		return sumry;
	}
	/**
	 * @param sumry the sumry to set
	 */
	public void setSumry(String sumry) {
		this.sumry = sumry;
	}
	/**
	 * @return the tkawyState
	 */
	public String getTkawyState() {
		return tkawyState;
	}
	/**
	 * @param tkawyState the tkawyState to set
	 */
	public void setTkawyState(String tkawyState) {
		this.tkawyState = tkawyState;
	}
	/**
	 * @return the apprId
	 */
	public String getApprId() {
		return apprId;
	}
	/**
	 * @param apprId the apprId to set
	 */
	public void setApprId(String apprId) {
		this.apprId = apprId;
	}
	/**
	 * @return the crqfSeq
	 */
	public String getCrqfSeq() {
		return crqfSeq;
	}
	/**
	 * @param crqfSeq the crqfSeq to set
	 */
	public void setCrqfSeq(String crqfSeq) {
		this.crqfSeq = crqfSeq;
	}
	/**
	 * @return the crqfNm
	 */
	public String getCrqfNm() {
		return crqfNm;
	}
	/**
	 * @param crqfNm the crqfNm to set
	 */
	public void setCrqfNm(String crqfNm) {
		this.crqfNm = crqfNm;
	}
	/**
	 * @return the crtfDt
	 */
	public String getCrtfDt() {
		return crtfDt;
	}
	/**
	 * @param crtfDt the crtfDt to set
	 */
	public void setCrtfDt(String crtfDt) {
		this.crtfDt = crtfDt;
	}
	/**
	 * @return the fileId
	 */
	public String getFileId() {
		return fileId;
	}
	/**
	 * @param fileId the fileId to set
	 */
	public void setFileId(String fileId) {
		this.fileId = fileId;
	}
	/**
	 * @return the careSeq
	 */
	public String getCareSeq() {
		return careSeq;
	}
	/**
	 * @param careSeq the careSeq to set
	 */
	public void setCareSeq(String careSeq) {
		this.careSeq = careSeq;
	}
	/**
	 * @return the careNm
	 */
	public String getCareNm() {
		return careNm;
	}
	/**
	 * @param careNm the careNm to set
	 */
	public void setCareNm(String careNm) {
		this.careNm = careNm;
	}
	/**
	 * @return the chrgJob
	 */
	public String getChrgJob() {
		return chrgJob;
	}
	/**
	 * @param chrgJob the chrgJob to set
	 */
	public void setChrgJob(String chrgJob) {
		this.chrgJob = chrgJob;
	}
	/**
	 * @return the rsfcSe
	 */
	public String getRsfcSe() {
		return rsfcSe;
	}
	/**
	 * @param rsfcSe the rsfcSe to set
	 */
	public void setRsfcSe(String rsfcSe) {
		this.rsfcSe = rsfcSe;
	}
	/**
	 * @return the acad
	 */
	public String getAcad() {
		return acad;
	}
	/**
	 * @param acad the acad to set
	 */
	public void setAcad(String acad) {
		this.acad = acad;
	}
	/**
	 * @return the major
	 */
	public String getMajor() {
		return major;
	}
	/**
	 * @param major the major to set
	 */
	public void setMajor(String major) {
		this.major = major;
	}
	/**
	 * @return the joincDt
	 */
	public String getJoincDt() {
		return joincDt;
	}
	/**
	 * @param joincDt the joincDt to set
	 */
	public void setJoincDt(String joincDt) {
		this.joincDt = joincDt;
	}
	/**
	 * @return the brtdDt
	 */
	public String getBrtdDt() {
		return brtdDt;
	}
	/**
	 * @param brtdDt the brtdDt to set
	 */
	public void setBrtdDt(String brtdDt) {
		this.brtdDt = brtdDt;
	}
	/**
	 * @return the crtfcNo
	 */
	public String getCrtfcNo() {
		return crtfcNo;
	}
	/**
	 * @param crtfcNo the crtfcNo to set
	 */
	public void setCrtfcNo(String crtfcNo) {
		this.crtfcNo = crtfcNo;
	}
	/**
	 * @return the sexMw
	 */
	public String getSexMw() {
		return sexMw;
	}
	/**
	 * @param sexMw the sexMw to set
	 */
	public void setSexMw(String sexMw) {
		this.sexMw = sexMw;
	}
	/**
	 * @return the cmskIdx
	 */
	public String getCmskIdx() {
		return cmskIdx;
	}
	/**
	 * @param cmskIdx the cmskIdx to set
	 */
	public void setCmskIdx(String cmskIdx) {
		this.cmskIdx = cmskIdx;
	}
	/**
	 * @return the beginDt
	 */
	public String getBeginDt() {
		return beginDt;
	}
	/**
	 * @param beginDt the beginDt to set
	 */
	public void setBeginDt(String beginDt) {
		this.beginDt = beginDt;
	}
	/**
	 * @return the endDt
	 */
	public String getEndDt() {
		return endDt;
	}
	/**
	 * @param endDt the endDt to set
	 */
	public void setEndDt(String endDt) {
		this.endDt = endDt;
	}
	/**
	 * @return the inexIe
	 */
	public String getInexIe() {
		return inexIe;
	}
	/**
	 * @param inexIe the inexIe to set
	 */
	public void setInexIe(String inexIe) {
		this.inexIe = inexIe;
	}
	/**
	 * @return the subject
	 */
	public String getSubject() {
		return subject;
	}
	/**
	 * @param subject the subject to set
	 */
	public void setSubject(String subject) {
		this.subject = subject;
	}
	/**
	 * @return the extrInstNm
	 */
	public String getExtrInstNm() {
		return extrInstNm;
	}
	/**
	 * @param extrInstNm the extrInstNm to set
	 */
	public void setExtrInstNm(String extrInstNm) {
		this.extrInstNm = extrInstNm;
	}
	/**
	 * @return the testItemNm
	 */
	public String getTestItemNm() {
		return testItemNm;
	}
	/**
	 * @param testItemNm the testItemNm to set
	 */
	public void setTestItemNm(String testItemNm) {
		this.testItemNm = testItemNm;
	}
	/**
	 * @return the testRst
	 */
	public String getTestRst() {
		return testRst;
	}
	/**
	 * @param testRst the testRst to set
	 */
	public void setTestRst(String testRst) {
		this.testRst = testRst;
	}
	/**
	 * @return the edminIdx
	 */
	public String getEdminIdx() {
		return edminIdx;
	}
	/**
	 * @param edminIdx the edminIdx to set
	 */
	public void setEdminIdx(String edminIdx) {
		this.edminIdx = edminIdx;
	}
	/**
	 * @return the mngtInstNm
	 */
	public String getMngtInstNm() {
		return mngtInstNm;
	}
	/**
	 * @param mngtInstNm the mngtInstNm to set
	 */
	public void setMngtInstNm(String mngtInstNm) {
		this.mngtInstNm = mngtInstNm;
	}
	/**
	 * @return the edcPlace
	 */
	public String getEdcPlace() {
		return edcPlace;
	}
	/**
	 * @param edcPlace the edcPlace to set
	 */
	public void setEdcPlace(String edcPlace) {
		this.edcPlace = edcPlace;
	}
	/**
	 * @return the edcObj
	 */
	public String getEdcObj() {
		return edcObj;
	}
	/**
	 * @param edcObj the edcObj to set
	 */
	public void setEdcObj(String edcObj) {
		this.edcObj = edcObj;
	}
	/**
	 * @return the aplp
	 */
	public String getAplp() {
		return aplp;
	}
	/**
	 * @param aplp the aplp to set
	 */
	public void setAplp(String aplp) {
		this.aplp = aplp;
	}
	/**
	 * @return the positionname
	 */
	public String getPositionname() {
		return positionname;
	}
	/**
	 * @param positionname the positionname to set
	 */
	public void setPositionname(String positionname) {
		this.positionname = positionname;
	}
	/**
	 * @return the deptname
	 */
	public String getDeptname() {
		return deptname;
	}
	/**
	 * @param deptname the deptname to set
	 */
	public void setDeptname(String deptname) {
		this.deptname = deptname;
	}
	public String getRsfc12() {
		return rsfc12;
	}
	public void setRsfc12(String rsfc12) {
		this.rsfc12 = rsfc12;
	}
	public String getRsfc13() {
		return rsfc13;
	}
	public void setRsfc13(String rsfc13) {
		this.rsfc13 = rsfc13;
	}
	public String getRsfc14() {
		return rsfc14;
	}
	public void setRsfc14(String rsfc14) {
		this.rsfc14 = rsfc14;
	}
	public String getRsfc15() {
		return rsfc15;
	}
	public void setRsfc15(String rsfc15) {
		this.rsfc15 = rsfc15;
	}
	public String getRsfc16() {
		return rsfc16;
	}
	public void setRsfc16(String rsfc16) {
		this.rsfc16 = rsfc16;
	}
	public String getRsfc17() {
		return rsfc17;
	}
	public void setRsfc17(String rsfc17) {
		this.rsfc17 = rsfc17;
	}
	public String getRsfc18() {
		return rsfc18;
	}
	public void setRsfc18(String rsfc18) {
		this.rsfc18 = rsfc18;
	}
	public String getRsfc19() {
		return rsfc19;
	}
	public void setRsfc19(String rsfc19) {
		this.rsfc19 = rsfc19;
	}
	public String getRsfc20() {
		return rsfc20;
	}
	public void setRsfc20(String rsfc20) {
		this.rsfc20 = rsfc20;
	}
	public String getRsfc21() {
		return rsfc21;
	}
	public void setRsfc21(String rsfc21) {
		this.rsfc21 = rsfc21;
	}
	public String getRsfc22() {
		return rsfc22;
	}
	public void setRsfc22(String rsfc22) {
		this.rsfc22 = rsfc22;
	}
	public String getRsfc23() {
		return rsfc23;
	}
	public void setRsfc23(String rsfc23) {
		this.rsfc23 = rsfc23;
	}
	public String getRsfc24() {
		return rsfc24;
	}
	public void setRsfc24(String rsfc24) {
		this.rsfc24 = rsfc24;
	}
	public String getRsfc25() {
		return rsfc25;
	}
	public void setRsfc25(String rsfc25) {
		this.rsfc25 = rsfc25;
	}
	public String getRsfc26() {
		return rsfc26;
	}
	public void setRsfc26(String rsfc26) {
		this.rsfc26 = rsfc26;
	}
	public String getRsfc27() {
		return rsfc27;
	}
	public void setRsfc27(String rsfc27) {
		this.rsfc27 = rsfc27;
	}
	public String getRsfc28() {
		return rsfc28;
	}
	public void setRsfc28(String rsfc28) {
		this.rsfc28 = rsfc28;
	}
	public String getRsfc29() {
		return rsfc29;
	}
	public void setRsfc29(String rsfc29) {
		this.rsfc29 = rsfc29;
	}
	public String getRsfc30() {
		return rsfc30;
	}
	public void setRsfc30(String rsfc30) {
		this.rsfc30 = rsfc30;
	}
	public String getRsfc31() {
		return rsfc31;
	}
	public void setRsfc31(String rsfc31) {
		this.rsfc31 = rsfc31;
	}
	public String getRsfc32() {
		return rsfc32;
	}
	public void setRsfc32(String rsfc32) {
		this.rsfc32 = rsfc32;
	}
	public String getRsfc33() {
		return rsfc33;
	}
	public void setRsfc33(String rsfc33) {
		this.rsfc33 = rsfc33;
	}
	public String getRsfc34() {
		return rsfc34;
	}
	public void setRsfc34(String rsfc34) {
		this.rsfc34 = rsfc34;
	}
	public String getRsfc35() {
		return rsfc35;
	}
	public void setRsfc35(String rsfc35) {
		this.rsfc35 = rsfc35;
	}
	public String getRsfc36() {
		return rsfc36;
	}
	public void setRsfc36(String rsfc36) {
		this.rsfc36 = rsfc36;
	}
	public String getRsfc37() {
		return rsfc37;
	}
	public void setRsfc37(String rsfc37) {
		this.rsfc37 = rsfc37;
	}
	public String getRsfc38() {
		return rsfc38;
	}
	public void setRsfc38(String rsfc38) {
		this.rsfc38 = rsfc38;
	}
	public String getRsfc39() {
		return rsfc39;
	}
	public void setRsfc39(String rsfc39) {
		this.rsfc39 = rsfc39;
	}
	public String getRsfc40() {
		return rsfc40;
	}
	public void setRsfc40(String rsfc40) {
		this.rsfc40 = rsfc40;
	}
	public String getRsfc41() {
		return rsfc41;
	}
	public void setRsfc41(String rsfc41) {
		this.rsfc41 = rsfc41;
	}
	public String getRsfc42() {
		return rsfc42;
	}
	public void setRsfc42(String rsfc42) {
		this.rsfc42 = rsfc42;
	}
	public String getRsfc43() {
		return rsfc43;
	}
	public void setRsfc43(String rsfc43) {
		this.rsfc43 = rsfc43;
	}
	public String getRsfc44() {
		return rsfc44;
	}
	public void setRsfc44(String rsfc44) {
		this.rsfc44 = rsfc44;
	}
	public String getRsfc45() {
		return rsfc45;
	}
	public void setRsfc45(String rsfc45) {
		this.rsfc45 = rsfc45;
	}
	public String getRsfc46() {
		return rsfc46;
	}
	public void setRsfc46(String rsfc46) {
		this.rsfc46 = rsfc46;
	}
	public String getRsfc47() {
		return rsfc47;
	}
	public void setRsfc47(String rsfc47) {
		this.rsfc47 = rsfc47;
	}
	public String getRsfc48() {
		return rsfc48;
	}
	public void setRsfc48(String rsfc48) {
		this.rsfc48 = rsfc48;
	}
	public String getRsfc06Cd() {
		return rsfc06Cd;
	}
	public void setRsfc06Cd(String rsfc06Cd) {
		this.rsfc06Cd = rsfc06Cd;
	}
	public String getRsfc08Cd() {
		return rsfc08Cd;
	}
	public void setRsfc08Cd(String rsfc08Cd) {
		this.rsfc08Cd = rsfc08Cd;
	}
	public String getRsfc010Cd() {
		return rsfc010Cd;
	}
	public void setRsfc010Cd(String rsfc010Cd) {
		this.rsfc010Cd = rsfc010Cd;
	}
	public String getRsfc011Cd() {
		return rsfc011Cd;
	}
	public void setRsfc011Cd(String rsfc011Cd) {
		this.rsfc011Cd = rsfc011Cd;
	}
	public String getRsfc012Cd() {
		return rsfc012Cd;
	}
	public void setRsfc012Cd(String rsfc012Cd) {
		this.rsfc012Cd = rsfc012Cd;
	}
	public String getRsfc013Cd() {
		return rsfc013Cd;
	}
	public void setRsfc013Cd(String rsfc013Cd) {
		this.rsfc013Cd = rsfc013Cd;
	}
	public String getRsfc014Cd() {
		return rsfc014Cd;
	}
	public void setRsfc014Cd(String rsfc014Cd) {
		this.rsfc014Cd = rsfc014Cd;
	}
	public String getRsfc06() {
		return rsfc06;
	}
	public void setRsfc06(String rsfc06) {
		this.rsfc06 = rsfc06;
	}
	public String getRsfc08() {
		return rsfc08;
	}
	public void setRsfc08(String rsfc08) {
		this.rsfc08 = rsfc08;
	}
	public String getRsfc010() {
		return rsfc010;
	}
	public void setRsfc010(String rsfc010) {
		this.rsfc010 = rsfc010;
	}
	public String getRsfc011() {
		return rsfc011;
	}
	public void setRsfc011(String rsfc011) {
		this.rsfc011 = rsfc011;
	}
	public String getRsfc012() {
		return rsfc012;
	}
	public void setRsfc012(String rsfc012) {
		this.rsfc012 = rsfc012;
	}
	public String getRsfc013() {
		return rsfc013;
	}
	public void setRsfc013(String rsfc013) {
		this.rsfc013 = rsfc013;
	}
	public String getRsfc014() {
		return rsfc014;
	}
	public void setRsfc014(String rsfc014) {
		this.rsfc014 = rsfc014;
	}
	public String getCfDt() {
		return cfDt;
	}
	public void setCfDt(String cfDt) {
		this.cfDt = cfDt;
	}
	public String getCfNo() {
		return cfNo;
	}
	public void setCfNo(String cfNo) {
		this.cfNo = cfNo;
	}
	public String getDocSeq() {
		return docSeq;
	}
	public void setDocSeq(String docSeq) {
		this.docSeq = docSeq;
	}
	public String getRsfc01_1() {
		return rsfc01_1;
	}
	public void setRsfc01_1(String rsfc01_1) {
		this.rsfc01_1 = rsfc01_1;
	}
	public String getRsfc01Cd_1() {
		return rsfc01Cd_1;
	}
	public void setRsfc01Cd_1(String rsfc01Cd_1) {
		this.rsfc01Cd_1 = rsfc01Cd_1;
	}
	public String getRsfc04_1() {
		return rsfc04_1;
	}
	public void setRsfc04_1(String rsfc04_1) {
		this.rsfc04_1 = rsfc04_1;
	}
	public String getRsfc04Cd_1() {
		return rsfc04Cd_1;
	}
	public void setRsfc04Cd_1(String rsfc04Cd_1) {
		this.rsfc04Cd_1 = rsfc04Cd_1;
	}
	public String getRsfc01z() {
		return rsfc01z;
	}
	public void setRsfc01z(String rsfc01z) {
		this.rsfc01z = rsfc01z;
	}
	public String getRsfc01Cdz() {
		return rsfc01Cdz;
	}
	public void setRsfc01Cdz(String rsfc01Cdz) {
		this.rsfc01Cdz = rsfc01Cdz;
	}
	public String getRsfc04z() {
		return rsfc04z;
	}
	public void setRsfc04z(String rsfc04z) {
		this.rsfc04z = rsfc04z;
	}
	public String getRsfc04Cdz() {
		return rsfc04Cdz;
	}
	public void setRsfc04Cdz(String rsfc04Cdz) {
		this.rsfc04Cdz = rsfc04Cdz;
	}
	/**
	 * @return the inexIe2
	 */
	public String getInexIe2() {
		return inexIe2;
	}
	/**
	 * @param inexIe2 the inexIe2 to set
	 */
	public void setInexIe2(String inexIe2) {
		this.inexIe2 = inexIe2;
	}

    /**
	 * @return the auditYn
	 */
	public String getAuditYn() {
		return auditYn;
	}
	/**
	 * @param auditYn the auditYn to set
	 */
	public void setAuditYn(String auditYn) {
		this.auditYn = auditYn;
	}

	/**
	 * @return the chngNm
	 */
	public String getChngNm() {
		return chngNm;
	}
	/**
	 * @param chngNm the chngNm to set
	 */
	public void setChngNm(String chngNm) {
		this.chngNm = chngNm;
	}






}