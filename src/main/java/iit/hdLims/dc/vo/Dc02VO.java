package iit.hdLims.dc.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class Dc02VO {
	private String judgeIdx, judge1Se, judge2Se, judgeDt, judgeInst;
	private String subject, state, skilId, skilNm, substId, substNm, skilCnfm, content;
	private String fileId, chngId, chngNm, chngDate;
	private String chngDt1, chngDt2, searchType;
	/**
	 * @return the searchType
	 */
	public String getSearchType() {
		return searchType;
	}
	/**
	 * @param searchType the searchType to set
	 */
	public void setSearchType(String searchType) {
		this.searchType = searchType;
	}
	/**
	 * @return the chngDt1
	 */
	public String getChngDt1() {
		return chngDt1;
	}
	/**
	 * @param chngDt1 the chngDt1 to set
	 */
	public void setChngDt1(String chngDt1) {
		this.chngDt1 = chngDt1;
	}
	/**
	 * @return the chngDt2
	 */
	public String getChngDt2() {
		return chngDt2;
	}
	/**
	 * @param chngDt2 the chngDt2 to set
	 */
	public void setChngDt2(String chngDt2) {
		this.chngDt2 = chngDt2;
	}
	/**
	 * @return the judgeIdx
	 */
	public String getJudgeIdx() {
		return judgeIdx;
	}
	/**
	 * @param judgeIdx the judgeIdx to set
	 */
	public void setJudgeIdx(String judgeIdx) {
		this.judgeIdx = judgeIdx;
	}
	/**
	 * @return the judge1Se
	 */
	public String getJudge1Se() {
		return judge1Se;
	}
	/**
	 * @param judge1Se the judge1Se to set
	 */
	public void setJudge1Se(String judge1Se) {
		this.judge1Se = judge1Se;
	}
	/**
	 * @return the judge2Se
	 */
	public String getJudge2Se() {
		return judge2Se;
	}
	/**
	 * @param judge2Se the judge2Se to set
	 */
	public void setJudge2Se(String judge2Se) {
		this.judge2Se = judge2Se;
	}
	/**
	 * @return the judgeDt
	 */
	public String getJudgeDt() {
		return judgeDt;
	}
	/**
	 * @param judgeDt the judgeDt to set
	 */
	public void setJudgeDt(String judgeDt) {
		this.judgeDt = judgeDt;
	}
	/**
	 * @return the judgeInst
	 */
	public String getJudgeInst() {
		return judgeInst;
	}
	/**
	 * @param judgeInst the judgeInst to set
	 */
	public void setJudgeInst(String judgeInst) {
		this.judgeInst = judgeInst;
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
	 * @return the state
	 */
	public String getState() {
		return state;
	}
	/**
	 * @param state the state to set
	 */
	public void setState(String state) {
		this.state = state;
	}
	/**
	 * @return the skilId
	 */
	public String getSkilId() {
		return skilId;
	}
	/**
	 * @param skilId the skilId to set
	 */
	public void setSkilId(String skilId) {
		this.skilId = skilId;
	}
	/**
	 * @return the skilNm
	 */
	public String getSkilNm() {
		return skilNm;
	}
	/**
	 * @param skilNm the skilNm to set
	 */
	public void setSkilNm(String skilNm) {
		this.skilNm = skilNm;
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
	 * @return the substNm
	 */
	public String getSubstNm() {
		return substNm;
	}
	/**
	 * @param substNm the substNm to set
	 */
	public void setSubstNm(String substNm) {
		this.substNm = substNm;
	}
	/**
	 * @return the skilCnfm
	 */
	public String getSkilCnfm() {
		return skilCnfm;
	}
	/**
	 * @param skilCnfm the skilCnfm to set
	 */
	public void setSkilCnfm(String skilCnfm) {
		this.skilCnfm = skilCnfm;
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
}
