package iit.hdwp.in.service;

import iit.hdwp.in.vo.In0102VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface In0102Service {

	public List<In0102VO> selectIssueList(EgovMap map);

	public int issueSave(EgovMap map);

	public In0102VO selectIssue(EgovMap egovMap) throws Exception;

	public int issueDelete(EgovMap map) throws Exception;
}
