package iit.hdLims.om.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class Om02SubVO {
	private String ordrIdx, mtlrClCd, fixAmut, mtlrClNm;

	/**
	 * @return the mtlrClNm
	 */
	public String getMtlrClNm() {
		return mtlrClNm;
	}

	/**
	 * @param mtlrClNm the mtlrClNm to set
	 */
	public void setMtlrClNm(String mtlrClNm) {
		this.mtlrClNm = mtlrClNm;
	}

	/**
	 * @return the ordrIdx
	 */
	public String getOrdrIdx() {
		return ordrIdx;
	}

	/**
	 * @param ordrIdx the ordrIdx to set
	 */
	public void setOrdrIdx(String ordrIdx) {
		this.ordrIdx = ordrIdx;
	}

	/**
	 * @return the mtlrClCd
	 */
	public String getMtlrClCd() {
		return mtlrClCd;
	}

	/**
	 * @param mtlrClCd the mtlrClCd to set
	 */
	public void setMtlrClCd(String mtlrClCd) {
		this.mtlrClCd = mtlrClCd;
	}

	/**
	 * @return the fixAmut
	 */
	public String getFixAmut() {
		return fixAmut;
	}

	/**
	 * @param fixAmut the fixAmut to set
	 */
	public void setFixAmut(String fixAmut) {
		this.fixAmut = fixAmut;
	}
}
