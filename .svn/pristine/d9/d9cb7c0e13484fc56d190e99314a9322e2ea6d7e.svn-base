package iit.hdLims.ar.controller;

import java.util.List;

import iit.hdLims.ar.service.Ar05Service;
import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.util.CommonUtil;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Ar05Controller {

	@Autowired
	private Ar05Service ar05Service;

	/**
	 * 수수료입금확인 화면
	 */
    @RequestMapping("ar/ar0501M.lims")
    public String ar05(HttpServletRequest request, Model model, ArReqVO arReqVO) throws Exception {

        return "/ar/ar0501M";
    }

    /**
  	 * 의뢰목록 조회
  	 */
      @RequestMapping("ar/selectListArSeqFee.lims")
  	@ResponseBody
  	public List<ArReqVO> selectListArSeqFee(HttpServletRequest request, ArReqVO arReqVO) throws Exception {

  		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
  		return ar05Service.selectListArSeqFee(egovMap);
  	}

	  /**
		 * 계좌정보 조회
		 */
	    @RequestMapping("ar/selectAccountList.lims")
		@ResponseBody
		public List<ArReqVO> selectAccountList(HttpServletRequest request, ArReqVO arReqVO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		return ar05Service.selectAccountList(egovMap);
	}

 	 /**
  	 * 수수료 저장
  	 *
  	 */
  	@RequestMapping(value="ar/updateArSeqFee.lims", method=RequestMethod.POST)
  	@ResponseBody
  	public int updateArSeqFee(HttpServletRequest request,@RequestBody ArReqVO arReqVO) throws Exception {
  		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
  		return ar05Service.updateArSeqFee(egovMap);
  	}

}
