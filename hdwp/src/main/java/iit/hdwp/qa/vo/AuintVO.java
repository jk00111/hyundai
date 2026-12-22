package iit.hdwp.qa.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import iit.hdwp.cm.vo.CommonVO;

@JsonIgnoreProperties(ignoreUnknown=true)
public class AuintVO extends CommonVO {
    private Integer   auintIdx     ; /* 유권해석IDX              NUMBER(22)     */
    private String questSubject    ; /* 질의제목                 VARCHAR2(200)  */
    private String questContent    ; /* 질의내용                 VARCHAR2(1000) */
    private String answerContent   ; /* 답변내용                 VARCHAR2(1000) */
    private String ministry        ; /* 처리기관                 VARCHAR2(100)  */
    private String ministryChrg    ; /* 처리기관_담당자          VARCHAR2(100)  */
    private String createNm        ; /* 생성자ID                 VARCHAR2(20)   */
    private String notiYn		   ; /* 		                 VARCHAR2(1)   */

    /** 검색조건 */
    private String choice;
    private String choiceTx;
    private String tagNm;

	/**
	 * @return the auintIdx
	 */
	public Integer getAuintIdx() {
		return auintIdx;
	}
	/**
	 * @param auintIdx the auintIdx to set
	 */
	public void setAuintIdx(Integer auintIdx) {
		this.auintIdx = auintIdx;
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
	 * @return the ministry
	 */
	public String getMinistry() {
		return ministry;
	}
	/**
	 * @param ministry the ministry to set
	 */
	public void setMinistry(String ministry) {
		this.ministry = ministry;
	}
	/**
	 * @return the ministryChrg
	 */
	public String getMinistryChrg() {
		return ministryChrg;
	}
	/**
	 * @param ministryChrg the ministryChrg to set
	 */
	public void setMinistryChrg(String ministryChrg) {
		this.ministryChrg = ministryChrg;
	}
	/**
	 * @return the createNm
	 */
	public String getCreateNm() {
		return createNm;
	}
	/**
	 * @param createNm the createNm to set
	 */
	public void setCreateNm(String createNm) {
		this.createNm = createNm;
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
	 * @return the notiYn
	 */
	public String getNotiYn() {
		return notiYn;
	}
	/**
	 * @param notiYn the notiYn to set
	 */
	public void setNotiYn(String notiYn) {
		this.notiYn = notiYn;
	}
	/**
	 * @return the tagNm
	 */
	public String getTagNm() {
		return tagNm;
	}
	/**
	 * @param tagNm the tagNm to set
	 */
	public void setTagNm(String tagNm) {
		this.tagNm = tagNm;
	}

}
