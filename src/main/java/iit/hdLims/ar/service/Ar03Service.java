package iit.hdLims.ar.service;

import iit.hdLims.ar.vo.ArReqVO;

public interface Ar03Service {

	public ArReqVO saveReqLabSkilCheck(ArReqVO arReqVO) throws Exception;

	public ArReqVO saveReqLabSkilDel(ArReqVO arReqVO) throws Exception;

	public ArReqVO approvalQult(ArReqVO arReqVO) throws Exception;

	public ArReqVO cancleQult(ArReqVO arReqVO) throws Exception;

}
