package iit.hdwp.in.vo;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import iit.hdwp.cm.vo.CommonVO;
import iit.hdwp.util.egov.file.EgovFormBasedFileVO;

/* =========================================================
 *   Table Name    : IN_EDC_DTA
 *   Description   :
 *   Creation Date :
 *   VO Gen Sql    :
 * ========================================================= */
@JsonIgnoreProperties(ignoreUnknown=true)
public class In04VO extends CommonVO {

	private Integer edcDtaIdx;
	private String createId   ;
    private String decDtaSe   ;
    private String subject  ;
    private String content  ;
    private String openYn  ;
    private String fileId  ;
    private String thimgFileId;
    private Integer thimgFileSeq;
    private String delYn;
    private String codeName;
    private String openYnKor;

    private List<EgovFormBasedFileVO> fileList;

    private String choice;
    private String choiceTx;

    private String popYn;
    private String popBeginDate;
    private String popEndDate;

	/**
	 * @return the openYnKor
	 */
	public String getOpenYnKor() {
		return openYnKor;
	}
	/**
	 * @param openYnKor the openYnKor to set
	 */
	public void setOpenYnKor(String openYnKor) {
		this.openYnKor = openYnKor;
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
	 * @return the decDtaSe
	 */
	public String getDecDtaSe() {
		return decDtaSe;
	}
	/**
	 * @param decDtaSe the decDtaSe to set
	 */
	public void setDecDtaSe(String decDtaSe) {
		this.decDtaSe = decDtaSe;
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
	 * @return the thimgFileId
	 */
	public String getThimgFileId() {
		return thimgFileId;
	}
	/**
	 * @param thimgFileId the thimgFileId to set
	 */
	public void setThimgFileId(String thimgFileId) {
		this.thimgFileId = thimgFileId;
	}
	/**
	 * @return the fileList
	 */
	public List<EgovFormBasedFileVO> getFileList() {
		return fileList;
	}
	/**
	 * @param fileList the fileList to set
	 */
	public void setFileList(List<EgovFormBasedFileVO> fileList) {
		this.fileList = fileList;
	}
	/**
	 * @return the edcDtaIdx
	 */
	public Integer getEdcDtaIdx() {
		return edcDtaIdx;
	}
	/**
	 * @param edcDtaIdx the edcDtaIdx to set
	 */
	public void setEdcDtaIdx(Integer edcDtaIdx) {
		this.edcDtaIdx = edcDtaIdx;
	}
	/**
	 * @return the delYn
	 */
	public String getDelYn() {
		return delYn;
	}
	/**
	 * @param delYn the delYn to set
	 */
	public void setDelYn(String delYn) {
		this.delYn = delYn;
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
	 * @return the thimgFileSeq
	 */
	public Integer getThimgFileSeq() {
		return thimgFileSeq;
	}
	/**
	 * @param thimgFileSeq the thimgFileSeq to set
	 */
	public void setThimgFileSeq(Integer thimgFileSeq) {
		this.thimgFileSeq = thimgFileSeq;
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
	 * @return the popYn
	 */
	public String getPopYn() {
		return popYn;
	}
	/**
	 * @param popYn the popYn to set
	 */
	public void setPopYn(String popYn) {
		this.popYn = popYn;
	}
	/**
	 * @return the popBeginDate
	 */
	public String getPopBeginDate() {
		return popBeginDate;
	}
	/**
	 * @param popBeginDate the popBeginDate to set
	 */
	public void setPopBeginDate(String popBeginDate) {
		this.popBeginDate = popBeginDate;
	}
	/**
	 * @return the popEndDate
	 */
	public String getPopEndDate() {
		return popEndDate;
	}
	/**
	 * @param popEndDate the popEndDate to set
	 */
	public void setPopEndDate(String popEndDate) {
		this.popEndDate = popEndDate;
	}






}