package iit.hdLims.dc.service;

import iit.hdLims.dc.vo.Dc02VO;

import java.util.List;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Dc02Service {

	public List<Dc02VO> selectDcJudgeLst(EgovMap map) throws Exception;

	public int dc0201Msave(EgovMap map) throws Exception;

	public int dc0201Mdel(EgovMap map) throws Exception;

	public int dc0201Mconfirm(EgovMap map) throws Exception;

}
