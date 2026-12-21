package iit.hdLims.dc.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.dc.service.Dc01Service;
import iit.hdLims.dc.vo.Dc01VO;
import iit.hdLims.util.CommonUtil;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Dc01Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Dc01Service dc01Service;

	/**
	 * 문서관리 화면 이동
	 * @return "/dc/dc0101M"
	 * @exception Exception
	 */
    @RequestMapping("dc/dc0101M.lims")
    public String dc0101M(Model model, Dc01VO dc01VO) throws Exception {
    	model.addAttribute("dc01VO", dc01VO);
        return "/dc/dc0101M";
    }
    /**
	 * 문서관리 저장
	 * @return int
	 * @exception Exception
	 */
    @RequestMapping(value="dc/dc0101MSave.lims", method=RequestMethod.POST)
    @ResponseBody
    public int dc0101MSave(Model model, @RequestBody Dc01VO dc01VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(dc01VO);
        return dc01Service.dc0101MSave(map);
    }
    /**
	 * 문서관리 조회
	 * @return List<Dc01VO>
	 * @exception Exception
	 */
    @RequestMapping("dc/selectDcDocLst.lims")
    @ResponseBody
    public List<Dc01VO> selectDcDocLst(Model model, Dc01VO dc01VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(dc01VO);
        return dc01Service.selectDcDocLst(map);
    }
    /**
	 * 문서관리 이력 조회
	 * @return List<Dc01VO>
	 * @exception Exception
	 */
    @RequestMapping(value="dc/selectDcDocHisLst.lims", method=RequestMethod.POST)
    @ResponseBody
    public List<Dc01VO> selectDcDocHisLst(Model model, @RequestBody Dc01VO dc01VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(dc01VO);
        return dc01Service.selectDcDocHisLst(map);
    }
    /**
	 * 문서관리 이력 저장
	 * @return int
	 * @exception Exception
	 */
    @RequestMapping("dc/doc0101MhisSave.lims")
    @ResponseBody
    public int doc0101MhisSave(Model model, Dc01VO dc01VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(dc01VO);
        return dc01Service.doc0101MhisSave(map);
    }
    /**
	 * 문서관리 이력 삭제
	 * @return int
	 * @exception Exception
	 */
    @RequestMapping(value="dc/doc0101MhisDel.lims", method=RequestMethod.POST)
    @ResponseBody
    public int doc0101MhisDel(Model model, @RequestBody Dc01VO dc01VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(dc01VO);
        return dc01Service.doc0101MhisDel(map);
    }

    /**
	 * 문서관리 삭제
	 * @return int
	 * @exception Exception
	 */
    @RequestMapping(value="dc/doc0101MDel.lims", method=RequestMethod.POST)
    @ResponseBody
    public int doc0101MDel(Model model, @RequestBody Dc01VO dc01VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(dc01VO);
        return dc01Service.doc0101MDel(map);
    }
    /**
   	 * 승인요청
   	 *
   	 */
   	@RequestMapping(value = "dc/dcApprSave.lims", method = RequestMethod.POST)
   	@ResponseBody
   	public int dcApprSave(HttpServletRequest request, @RequestBody Dc01VO dc01VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(dc01VO);
   		return dc01Service.dcApprSave(egovMap);
   	}
    /**
   	 * 승인요청 상세
   	 *
   	 */
   	@RequestMapping(value = "dc/dcApprDtlSave.lims", method = RequestMethod.POST)
   	@ResponseBody
   	public int dcApprDtlSave(HttpServletRequest request,@RequestBody Dc01VO dc01VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(dc01VO);
   		return dc01Service.dcApprDtlSave(egovMap);
   	}
    /**
   	 * 결재위치 업데이트
   	 *
   	 */
   	@RequestMapping(value = "dc/dcApprDtlPosSave.lims", method = RequestMethod.POST)
   	@ResponseBody
   	public int dcApprDtlPosSave(HttpServletRequest request,@RequestBody Dc01VO dc01VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(dc01VO);
   		return dc01Service.dcApprDtlPosSave(egovMap);
   	}
   	/**
	 * 결재ID업데이트
	 *
	 */
	@RequestMapping(value = "dc/dcApprIdSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public int dcApprIdSave(HttpServletRequest request,@RequestBody Dc01VO dc01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(dc01VO);
		return dc01Service.dcApprIdSave(egovMap);
	}
	/**
	 * 결재자명 조회
	 *
	 */
	 @RequestMapping("dc/apprNameList.lims")
	 @ResponseBody
	 public List<Dc01VO> apprNameList(HttpServletRequest request, Dc01VO dc01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(dc01VO);
		return dc01Service.apprNameList(egovMap);
	 }
}
