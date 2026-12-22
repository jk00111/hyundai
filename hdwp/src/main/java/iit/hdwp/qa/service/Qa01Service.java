package iit.hdwp.qa.service;

import java.util.List;

import iit.hdwp.qa.vo.QnaVO;
import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface Qa01Service {

	public QnaVO selectQna(EgovMap egovMap) throws Exception;

	public List<QnaVO> selectListQna(EgovMap egovMap) throws Exception;

	public QnaVO saveQna(EgovMap egovMap) throws Exception;

	public Integer updateAnswerUser(EgovMap egovMap) throws Exception;

	public int deleteQna(EgovMap egovMap) throws Exception;

}
