package iit.hdwp.sc.service;

import iit.hdwp.sc.vo.Sc02VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface Sc02Service {

	public List<Sc02VO> selectScDiatyChckList(EgovMap map) throws Exception;

	public List<Sc02VO> selectSc0201IDiaryChckIemList(EgovMap map) throws Exception;

	public EgovMap sc0201Isave(EgovMap map) throws Exception;

	public boolean sc0201ICheckSave(EgovMap map) throws Exception;

	public int scDiaryChckDelete(EgovMap map) throws Exception;

	public int sc0201MSave(EgovMap map) throws Exception;

	public int sc0201MTempSave(EgovMap map) throws Exception;

	public Sc02VO selectScDiatyAppr(EgovMap map) throws Exception;

	public int updateSc0201Mmanagt(EgovMap map) throws Exception;

	public int fileSave(EgovMap map) throws Exception;
}
