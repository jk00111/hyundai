package iit.hdwp.ra.service;

import iit.hdwp.ra.vo.Ra02VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface Ra02Service {

	public int vrtlReqSave(EgovMap map);

	public int avVrtlReqSave(EgovMap map);

	public int vrtlReqSaveSampleReal(EgovMap map) throws Exception;

	public int vrtlReqSaveReal(EgovMap map);

	public int vrtlReqModify(EgovMap map);

	public int reqNoSave(EgovMap map);

	public int vrtlReqDelete(EgovMap map);

	public List<Ra02VO> avVrtlReqSelect(EgovMap map);

	public List<Ra02VO> sampleGridList(EgovMap map);
}
