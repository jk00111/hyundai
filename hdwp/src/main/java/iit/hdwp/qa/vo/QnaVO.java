package iit.hdwp.qa.vo;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import iit.hdwp.cm.vo.CommonVO;

@JsonIgnoreProperties(ignoreUnknown=true)
public class QnaVO extends CommonVO {
    private Integer   qnaIdx       ; /* 질의답변IDX              NUMBER(22)     */
    private String reqDeptCd       ; /* 의뢰부서                 VARCHAR2(20)   */
    private String reqDeptNm       ; /* 의뢰명                  */
    private String reqUserId       ; /* 의뢰자ID_사번            VARCHAR2(20)   */
    private String reqUserNm       ; /* 의뢰자명   */
    private String banKnd          ; /* 영업종류_P07             VARCHAR2(6)    */
    private String banKndNm;
    private String brandMstCd      ; /* 브랜드마스터코드         VARCHAR2(100)  */
    private String brandNm		   ; /* 브랜드명*/
    private String openYn          ; /* 공개여부YN_Y공개         VARCHAR2(1)    */
    private String questSubject    ; /* 질의제목                 VARCHAR2(200)  */
    private String questContent    ; /* 질의내용                 VARCHAR2(1000) */
    private Integer   questFileId  ; /* 질의첨부파일ID           NUMBER(22)     */
    private String answerContent   ; /* 답변내용                 VARCHAR2(1000) */
    private Integer   answerFileId ; /* 답변첨부파일ID           NUMBER(22)     */
    private String qnaState        ; /* 진행상태_P17             VARCHAR2(6)    */
    private String qnaStateNm      ; /* 진행상태              VARCHAR2(6)    */
	//private Integer   alertId      ; /* 알람ID                 NUMBER(22)     */
    //private Integer   apprId       ; /* 결재ID                 NUMBER(22)     */
    private String answerUserId    ; /* 답변자ID                 VARCHAR2(20)   */
    private String answerUserNm    ; /* 답변자명                 VARCHAR2(20)   */
    private String answerDt        ; /*                          VARCHAR2(10)   */

    /** 검색조건 */
    private String choice;
    private String choiceTx;
    private String createDateStr;
    private String createDateEnd;

    private String qnaCode;

    private List<String> qnaType;

    private String legalYn, cookYn, envirYn, ingredYn, originYn, etcYn;
    private String chkPv;
    private String userId;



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
	 * @return the chkPv
	 */
	public String getChkPv() {
		return chkPv;
	}
	/**
	 * @param chkPv the chkPv to set
	 */
	public void setChkPv(String chkPv) {
		this.chkPv = chkPv;
	}
	/**
	 * @return the legalYn
	 */
	public String getLegalYn() {
		return legalYn;
	}
	/**
	 * @param legalYn the legalYn to set
	 */
	public void setLegalYn(String legalYn) {
		this.legalYn = legalYn;
	}
	/**
	 * @return the cookYn
	 */
	public String getCookYn() {
		return cookYn;
	}
	/**
	 * @param cookYn the cookYn to set
	 */
	public void setCookYn(String cookYn) {
		this.cookYn = cookYn;
	}
	/**
	 * @return the envirYn
	 */
	public String getEnvirYn() {
		return envirYn;
	}
	/**
	 * @param envirYn the envirYn to set
	 */
	public void setEnvirYn(String envirYn) {
		this.envirYn = envirYn;
	}
	/**
	 * @return the ingredYn
	 */
	public String getIngredYn() {
		return ingredYn;
	}
	/**
	 * @param ingredYn the ingredYn to set
	 */
	public void setIngredYn(String ingredYn) {
		this.ingredYn = ingredYn;
	}
	/**
	 * @return the originYn
	 */
	public String getOriginYn() {
		return originYn;
	}
	/**
	 * @param originYn the originYn to set
	 */
	public void setOriginYn(String originYn) {
		this.originYn = originYn;
	}
	/**
	 * @return the etcYn
	 */
	public String getEtcYn() {
		return etcYn;
	}
	/**
	 * @param etcYn the etcYn to set
	 */
	public void setEtcYn(String etcYn) {
		this.etcYn = etcYn;
	}
	/**
	 * @return the qnaType
	 */
	public List<String> getQnaType() {
		return qnaType;
	}
	/**
	 * @param qnaType the qnaType to set
	 */
	public void setQnaType(List<String> qnaType) {
		this.qnaType = qnaType;
	}
	/**
	 * @return the qnaCode
	 */
	public String getQnaCode() {
		return qnaCode;
	}
	/**
	 * @param qnaCode the qnaCode to set
	 */
	public void setQnaCode(String qnaCode) {
		this.qnaCode = qnaCode;
	}
	/**
	 * @return the qnaIdx
	 */
	public Integer getQnaIdx() {
		return qnaIdx;
	}
	/**
	 * @param qnaIdx the qnaIdx to set
	 */
	public void setQnaIdx(Integer qnaIdx) {
		this.qnaIdx = qnaIdx;
	}
	/**
	 * @return the reqDeptCd
	 */
	public String getReqDeptCd() {
		return reqDeptCd;
	}
	/**
	 * @param reqDeptCd the reqDeptCd to set
	 */
	public void setReqDeptCd(String reqDeptCd) {
		this.reqDeptCd = reqDeptCd;
	}
	/**
	 * @return the reqDeptNm
	 */
	public String getReqDeptNm() {
		return reqDeptNm;
	}
	/**
	 * @param reqDeptNm the reqDeptNm to set
	 */
	public void setReqDeptNm(String reqDeptNm) {
		this.reqDeptNm = reqDeptNm;
	}
	/**
	 * @return the reqUserId
	 */
	public String getReqUserId() {
		return reqUserId;
	}
	/**
	 * @param reqUserId the reqUserId to set
	 */
	public void setReqUserId(String reqUserId) {
		this.reqUserId = reqUserId;
	}
	/**
	 * @return the reqUserNm
	 */
	public String getReqUserNm() {
		return reqUserNm;
	}
	/**
	 * @param reqUserNm the reqUserNm to set
	 */
	public void setReqUserNm(String reqUserNm) {
		this.reqUserNm = reqUserNm;
	}
	/**
	 * @return the banKnd
	 */
	public String getBanKnd() {
		return banKnd;
	}
	/**
	 * @param banKnd the banKnd to set
	 */
	public void setBanKnd(String banKnd) {
		this.banKnd = banKnd;
	}
	/**
	 * @return the brandMstCd
	 */
	public String getBrandMstCd() {
		return brandMstCd;
	}
	/**
	 * @param brandMstCd the brandMstCd to set
	 */
	public void setBrandMstCd(String brandMstCd) {
		this.brandMstCd = brandMstCd;
	}
	/**
	 * @return the brandNm
	 */
	public String getBrandNm() {
		return brandNm;
	}
	/**
	 * @param brandNm the brandNm to set
	 */
	public void setBrandNm(String brandNm) {
		this.brandNm = brandNm;
	}
	/**
	 * @return the openYn
	 */
	public String getOpenYn() {
		return openYn;
	}
	/**
	 * @param openYn the openYn to set
	 */
	public void setOpenYn(String openYn) {
		this.openYn = openYn;
	}
	/**
	 * @return the questSubject
	 */
	public String getQuestSubject() {
		return questSubject;
	}
	/**
	 * @param questSubject the questSubject to set
	 */
	public void setQuestSubject(String questSubject) {
		this.questSubject = questSubject;
	}
	/**
	 * @return the questContent
	 */
	public String getQuestContent() {
		return questContent;
	}
	/**
	 * @param questContent the questContent to set
	 */
	public void setQuestContent(String questContent) {
		this.questContent = questContent;
	}
	/**
	 * @return the questFileId
	 */
	public Integer getQuestFileId() {
		return questFileId;
	}
	/**
	 * @param questFileId the questFileId to set
	 */
	public void setQuestFileId(Integer questFileId) {
		this.questFileId = questFileId;
	}
	/**
	 * @return the answerContent
	 */
	public String getAnswerContent() {
		return answerContent;
	}
	/**
	 * @param answerContent the answerContent to set
	 */
	public void setAnswerContent(String answerContent) {
		this.answerContent = answerContent;
	}
	/**
	 * @return the answerFileId
	 */
	public Integer getAnswerFileId() {
		return answerFileId;
	}
	/**
	 * @param answerFileId the answerFileId to set
	 */
	public void setAnswerFileId(Integer answerFileId) {
		this.answerFileId = answerFileId;
	}
	/**
	 * @return the qnaState
	 */
	public String getQnaState() {
		return qnaState;
	}
	/**
	 * @param qnaState the qnaState to set
	 */
	public void setQnaState(String qnaState) {
		this.qnaState = qnaState;
	}
	/**
	 * @return the answerUserId
	 */
	public String getAnswerUserId() {
		return answerUserId;
	}
	/**
	 * @param answerUserId the answerUserId to set
	 */
	public void setAnswerUserId(String answerUserId) {
		this.answerUserId = answerUserId;
	}
	/**
	 * @return the answerUserNm
	 */
	public String getAnswerUserNm() {
		return answerUserNm;
	}
	/**
	 * @param answerUserNm the answerUserNm to set
	 */
	public void setAnswerUserNm(String answerUserNm) {
		this.answerUserNm = answerUserNm;
	}
	/**
	 * @return the answerDt
	 */
	public String getAnswerDt() {
		return answerDt;
	}
	/**
	 * @param answerDt the answerDt to set
	 */
	public void setAnswerDt(String answerDt) {
		this.answerDt = answerDt;
	}
	/**
	 * @return the choice
	 */
	public String getChoice() {
		return choice;
	}
	/**
	 * @param choice the choice to set
	 */
	public void setChoice(String choice) {
		this.choice = choice;
	}
	/**
	 * @return the choiceTx
	 */
	public String getChoiceTx() {
		return choiceTx;
	}
	/**
	 * @param choiceTx the choiceTx to set
	 */
	public void setChoiceTx(String choiceTx) {
		this.choiceTx = choiceTx;
	}
	/**
	 * @return the banKndNm
	 */
	public String getBanKndNm() {
		return banKndNm;
	}
	/**
	 * @param banKndNm the banKndNm to set
	 */
	public void setBanKndNm(String banKndNm) {
		this.banKndNm = banKndNm;
	}
	/**
	 * @return the createDateStr
	 */
	public String getCreateDateStr() {
		return createDateStr;
	}
	/**
	 * @param createDateStr the createDateStr to set
	 */
	public void setCreateDateStr(String createDateStr) {
		this.createDateStr = createDateStr;
	}
	/**
	 * @return the createDateEnd
	 */
	public String getCreateDateEnd() {
		return createDateEnd;
	}
	/**
	 * @param createDateEnd the createDateEnd to set
	 */
	public void setCreateDateEnd(String createDateEnd) {
		this.createDateEnd = createDateEnd;
	}
    /**
	 * @return the qnaStateNm
	 */
	public String getQnaStateNm() {
		return qnaStateNm;
	}
	/**
	 * @param qnaStateNm the qnaStateNm to set
	 */
	public void setQnaStateNm(String qnaStateNm) {
		this.qnaStateNm = qnaStateNm;
	}

}
