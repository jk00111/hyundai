package iit.hdLims.ad.service.impl;

import iit.hdLims.ad.dao.Ad03DAO;
import iit.hdLims.ad.service.Ad03Service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;

@Service
public class Ad03ServiceImpl extends EgovAbstractServiceImpl implements Ad03Service {
	@Autowired
	private Ad03DAO ad03DAO;
}
