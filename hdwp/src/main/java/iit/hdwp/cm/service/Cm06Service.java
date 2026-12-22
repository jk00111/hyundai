package iit.hdwp.cm.service;

import iit.hdwp.cm.vo.Cm06VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Cm06Service {

	public List<Cm06VO> selectSmsGroupCombo(EgovMap map) throws Exception;

	public int smsGroupSave(EgovMap map) throws Exception;

	public int smsGroupDelete(EgovMap map) throws Exception;

	public int smsGroupUserSave(EgovMap map) throws Exception;

	public List<Cm06VO> selectSmsGroupUserList(EgovMap map) throws Exception;

	public List<Cm06VO> selectsmsInfoUser(EgovMap map) throws Exception;

	public EgovMap selectSmsInfo(EgovMap map) throws Exception;

	public int deleteSmsAllReLst(EgovMap map) throws Exception;

}
