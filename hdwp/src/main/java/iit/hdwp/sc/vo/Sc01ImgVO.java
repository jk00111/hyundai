package iit.hdwp.sc.vo;

import iit.hdwp.cm.vo.CommonVO;

import org.springframework.web.multipart.MultipartFile;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class Sc01ImgVO extends CommonVO {
	//file
	private String fileNm;
	private MultipartFile imgFile;

	//img
	private String chekImgPathNm, chekImgExplnDesc, itmSeq;
	private String chekImgExplnDesc1, chekImgExplnDesc2, chekImgExplnDesc3;

	private String chekImgOgnFileNm, chekImgSaveFileNm;

	private long size = 0L;

	//key
	private String chekTyCd, chekRegSeq, chekDt, chekObjCd, chekProgsSeq, chekObjSeq;
	private String chekItmJ1LvlCd, chekItmJ2LvlCd, chekItmJ3LvlCd, chekItmJ4LvlCd, chekItmJ5LvlCd;

	private String editable;

	private String random, rowIndex;
	/**
	 * @return the rowIndex
	 */
	public String getRowIndex() {
		return rowIndex;
	}
	/**
	 * @param rowIndex the rowIndex to set
	 */
	public void setRowIndex(String rowIndex) {
		this.rowIndex = rowIndex;
	}
	/**
	 * @return the random
	 */
	public String getRandom() {
		return random;
	}
	/**
	 * @param random the random to set
	 */
	public void setRandom(String random) {
		this.random = random;
	}
	/**
	 * @return the editable
	 */
	public String getEditable() {
		return editable;
	}
	/**
	 * @param editable the editable to set
	 */
	public void setEditable(String editable) {
		this.editable = editable;
	}
	/**
	 * @return the chekObjSeq
	 */
	public String getChekObjSeq() {
		return chekObjSeq;
	}
	/**
	 * @param chekObjSeq the chekObjSeq to set
	 */
	public void setChekObjSeq(String chekObjSeq) {
		this.chekObjSeq = chekObjSeq;
	}
	/**
	 * @return the size
	 */
	public long getSize() {
		return size;
	}
	/**
	 * @param size the size to set
	 */
	public void setSize(long size) {
		this.size = size;
	}
	/**
	 * @return the fileNm
	 */
	public String getFileNm() {
		return fileNm;
	}
	/**
	 * @param fileNm the fileNm to set
	 */
	public void setFileNm(String fileNm) {
		this.fileNm = fileNm;
	}
	/**
	 * @return the imgFile
	 */
	public MultipartFile getImgFile() {
		return imgFile;
	}
	/**
	 * @param imgFile the imgFile to set
	 */
	public void setImgFile(MultipartFile imgFile) {
		this.imgFile = imgFile;
	}
	/**
	 * @return the chekImgPathNm
	 */
	public String getChekImgPathNm() {
		return chekImgPathNm;
	}
	/**
	 * @param chekImgPathNm the chekImgPathNm to set
	 */
	public void setChekImgPathNm(String chekImgPathNm) {
		this.chekImgPathNm = chekImgPathNm;
	}
	/**
	 * @return the chekImgExplnDesc
	 */
	public String getChekImgExplnDesc() {
		return chekImgExplnDesc;
	}
	/**
	 * @param chekImgExplnDesc the chekImgExplnDesc to set
	 */
	public void setChekImgExplnDesc(String chekImgExplnDesc) {
		this.chekImgExplnDesc = chekImgExplnDesc;
	}
	/**
	 * @return the itmSeq
	 */
	public String getItmSeq() {
		return itmSeq;
	}
	/**
	 * @param itmSeq the itmSeq to set
	 */
	public void setItmSeq(String itmSeq) {
		this.itmSeq = itmSeq;
	}
	/**
	 * @return the chekImgExplnDesc1
	 */
	public String getChekImgExplnDesc1() {
		return chekImgExplnDesc1;
	}
	/**
	 * @param chekImgExplnDesc1 the chekImgExplnDesc1 to set
	 */
	public void setChekImgExplnDesc1(String chekImgExplnDesc1) {
		this.chekImgExplnDesc1 = chekImgExplnDesc1;
	}
	/**
	 * @return the chekImgExplnDesc2
	 */
	public String getChekImgExplnDesc2() {
		return chekImgExplnDesc2;
	}
	/**
	 * @param chekImgExplnDesc2 the chekImgExplnDesc2 to set
	 */
	public void setChekImgExplnDesc2(String chekImgExplnDesc2) {
		this.chekImgExplnDesc2 = chekImgExplnDesc2;
	}
	/**
	 * @return the chekImgExplnDesc3
	 */
	public String getChekImgExplnDesc3() {
		return chekImgExplnDesc3;
	}
	/**
	 * @param chekImgExplnDesc3 the chekImgExplnDesc3 to set
	 */
	public void setChekImgExplnDesc3(String chekImgExplnDesc3) {
		this.chekImgExplnDesc3 = chekImgExplnDesc3;
	}
	/**
	 * @return the chekImgOgnFileNm
	 */
	public String getChekImgOgnFileNm() {
		return chekImgOgnFileNm;
	}
	/**
	 * @param chekImgOgnFileNm the chekImgOgnFileNm to set
	 */
	public void setChekImgOgnFileNm(String chekImgOgnFileNm) {
		this.chekImgOgnFileNm = chekImgOgnFileNm;
	}
	/**
	 * @return the chekImgSaveFileNm
	 */
	public String getChekImgSaveFileNm() {
		return chekImgSaveFileNm;
	}
	/**
	 * @param chekImgSaveFileNm the chekImgSaveFileNm to set
	 */
	public void setChekImgSaveFileNm(String chekImgSaveFileNm) {
		this.chekImgSaveFileNm = chekImgSaveFileNm;
	}
	/**
	 * @return the chekTyCd
	 */
	public String getChekTyCd() {
		return chekTyCd;
	}
	/**
	 * @param chekTyCd the chekTyCd to set
	 */
	public void setChekTyCd(String chekTyCd) {
		this.chekTyCd = chekTyCd;
	}
	/**
	 * @return the chekRegSeq
	 */
	public String getChekRegSeq() {
		return chekRegSeq;
	}
	/**
	 * @param chekRegSeq the chekRegSeq to set
	 */
	public void setChekRegSeq(String chekRegSeq) {
		this.chekRegSeq = chekRegSeq;
	}
	/**
	 * @return the chekDt
	 */
	public String getChekDt() {
		return chekDt;
	}
	/**
	 * @param chekDt the chekDt to set
	 */
	public void setChekDt(String chekDt) {
		this.chekDt = chekDt;
	}
	/**
	 * @return the chekObjCd
	 */
	public String getChekObjCd() {
		return chekObjCd;
	}
	/**
	 * @param chekObjCd the chekObjCd to set
	 */
	public void setChekObjCd(String chekObjCd) {
		this.chekObjCd = chekObjCd;
	}
	/**
	 * @return the chekProgsSeq
	 */
	public String getChekProgsSeq() {
		return chekProgsSeq;
	}
	/**
	 * @param chekProgsSeq the chekProgsSeq to set
	 */
	public void setChekProgsSeq(String chekProgsSeq) {
		this.chekProgsSeq = chekProgsSeq;
	}
	/**
	 * @return the chekItmJ1LvlCd
	 */
	public String getChekItmJ1LvlCd() {
		return chekItmJ1LvlCd;
	}
	/**
	 * @param chekItmJ1LvlCd the chekItmJ1LvlCd to set
	 */
	public void setChekItmJ1LvlCd(String chekItmJ1LvlCd) {
		this.chekItmJ1LvlCd = chekItmJ1LvlCd;
	}
	/**
	 * @return the chekItmJ2LvlCd
	 */
	public String getChekItmJ2LvlCd() {
		return chekItmJ2LvlCd;
	}
	/**
	 * @param chekItmJ2LvlCd the chekItmJ2LvlCd to set
	 */
	public void setChekItmJ2LvlCd(String chekItmJ2LvlCd) {
		this.chekItmJ2LvlCd = chekItmJ2LvlCd;
	}
	/**
	 * @return the chekItmJ3LvlCd
	 */
	public String getChekItmJ3LvlCd() {
		return chekItmJ3LvlCd;
	}
	/**
	 * @param chekItmJ3LvlCd the chekItmJ3LvlCd to set
	 */
	public void setChekItmJ3LvlCd(String chekItmJ3LvlCd) {
		this.chekItmJ3LvlCd = chekItmJ3LvlCd;
	}
	/**
	 * @return the chekItmJ4LvlCd
	 */
	public String getChekItmJ4LvlCd() {
		return chekItmJ4LvlCd;
	}
	/**
	 * @param chekItmJ4LvlCd the chekItmJ4LvlCd to set
	 */
	public void setChekItmJ4LvlCd(String chekItmJ4LvlCd) {
		this.chekItmJ4LvlCd = chekItmJ4LvlCd;
	}
	/**
	 * @return the chekItmJ5LvlCd
	 */
	public String getChekItmJ5LvlCd() {
		return chekItmJ5LvlCd;
	}
	/**
	 * @param chekItmJ5LvlCd the chekItmJ5LvlCd to set
	 */
	public void setChekItmJ5LvlCd(String chekItmJ5LvlCd) {
		this.chekItmJ5LvlCd = chekItmJ5LvlCd;
	}

}
