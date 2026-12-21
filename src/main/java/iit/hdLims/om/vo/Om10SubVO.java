package iit.hdLims.om.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class Om10SubVO {
	//OM_MTLR_CL
	private String mtlrClCd, mtlrClNm, rfsdYn, useYn;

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
	 * @return the rfsdYn
	 */
	public String getRfsdYn() {
		return rfsdYn;
	}

	/**
	 * @param rfsdYn the rfsdYn to set
	 */
	public void setRfsdYn(String rfsdYn) {
		this.rfsdYn = rfsdYn;
	}

	/**
	 * @return the useYn
	 */
	public String getUseYn() {
		return useYn;
	}

	/**
	 * @param useYn the useYn to set
	 */
	public void setUseYn(String useYn) {
		this.useYn = useYn;
	}
}
