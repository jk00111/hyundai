package iit.hdwp.in.service;

import iit.hdwp.in.vo.In01VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface In01Service {

	public List<In01VO> selectIssueList(EgovMap map);

	public int issueSave(EgovMap map);

	public In01VO selectIssue(EgovMap egovMap) throws Exception;

	public int issueDelete(EgovMap map) throws Exception;
}
