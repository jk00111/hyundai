package iit.hdLims.ad.service.impl;

import iit.hdLims.ad.dao.Ad04DAO;
import iit.hdLims.ad.service.Ad04Service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;

@Service
public class Ad04ServiceImpl extends EgovAbstractServiceImpl implements Ad04Service {
	@Autowired
	private Ad04DAO ad04DAO;
}
