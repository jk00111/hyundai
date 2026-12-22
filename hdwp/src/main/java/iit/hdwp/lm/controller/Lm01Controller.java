package iit.hdwp.lm.controller;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.net.URLEncoder;
import java.util.HashMap;
import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import iit.hdwp.cm.service.Cm02Service;
import iit.hdwp.cm.vo.CodeVO;
import iit.hdwp.lm.service.Lm01Service;
import iit.hdwp.lm.vo.LM01VO;
import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;
import iit.hdwp.util.egov.EgovBasicLogger;
import iit.hdwp.util.egov.EgovProperties;
import iit.hdwp.util.egov.EgovResourceCloseHelper;
import iit.hdwp.util.egov.EgovWebUtil;
import iit.hdwp.util.egov.file.EgovFormBasedFileVO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.util.FileCopyUtils;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartHttpServletRequest;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Lm01Controller {

	@Autowired
    private Lm01Service lm01Service;

	@Autowired
    private Cm02Service cm02Service;
	/**
	 * 표시사항검토의뢰 화면 이동
	 * @return "/lm/lm0101I"
	 * @exception Exception
	 */
    @RequestMapping("lm/lm0101I.hdwp")
    public String lm0101I(Model model, LM01VO lm01VO) throws Exception {
    	model.addAttribute("lm01VO", lm01VO);
        return "/lm/lm0101I";
    }
    /**
	 * 표시사항검토의뢰 정보 저장
	 * @return int
	 * @exception Exception
	 */
    @RequestMapping(value = "lm/insertLabelReq.hdwp", method=RequestMethod.POST)
    @ResponseBody
    public int insertLabelReq(HttpServletRequest request, @RequestBody LM01VO lm01VO) throws Exception {
    	EgovMap egovMap = CommonUtil.voToEgovMap(lm01VO);
        return lm01Service.insertLabelReq(egovMap);
    }
    /**
	 * 표시사항검토현황 화면 이동
	 * @return "/lm/lm0101S"
	 * @exception Exception
	 */
    @RequestMapping("lm/lm0101S.hdwp")
    public String lm0101S(Model model, LM01VO lm01VO) throws Exception {
    	model.addAttribute("lm01VO", lm01VO);
        return "/lm/lm0101S";
    }
    /**
	 * 표시사항검토현황
	 * @return List<LM01VO>
	 * @exception Exception
	 */
    @RequestMapping("lm/selectLmLabelReqList.hdwp")
    @ResponseBody
    public List<LM01VO> selectLmLabelReqList(HttpServletRequest request, LM01VO lm01VO) throws Exception {
    	EgovMap egovMap = CommonUtil.voToEgovMap(lm01VO);
    	UserInfoVO userInfoVO = SessionCheck.getSession(request);
		egovMap.put("userId", userInfoVO.getUserId());
		egovMap.put("labSeYn", userInfoVO.getLabSeYn());
		egovMap.put("roleNo", userInfoVO.getRoleNo());
		System.out.println(userInfoVO.getRoleNo());


		return lm01Service.selectLmLabelReqList(egovMap);
    }
    /**
	 * 표시사항검토의뢰 정보 삭제
	 * @return int
	 * @exception Exception
	 */
    @RequestMapping("lm/deleteLmLabelReq.hdwp")
    @ResponseBody
    public int deleteLmLabelReq(HttpServletRequest request, LM01VO lm01VO) throws Exception {
    	EgovMap egovMap = CommonUtil.voToEgovMap(lm01VO);
        return lm01Service.deleteLmLabelReq(egovMap);
    }
    /**
	 * 검토담당자배정 화면 이동
	 * @return "/lm/lm0101A"
	 * @exception Exception
	 */
    @RequestMapping("lm/lm0101A.hdwp")
    public String lm0101A(HttpServletRequest request, Model model, LM01VO lm01VO) throws Exception {
    	EgovMap egovMap = CommonUtil.voToEgovMap(lm01VO);
    	//디테일 정보 select
    	lm01VO = lm01Service.selectLmLabelReqDetail(egovMap);
    	UserInfoVO userInfoVO = SessionCheck.getSession(request);

    	String eState = lm01VO.getReqState();

//    	if(!eState.equals("P17005")){
//			if(!userInfoVO.getLabSeYn().equals("Y") && !userInfoVO.getRoleNo().equals(20)){
//		    	lm01VO.setJdgNm(null);
//		    	lm01VO.setJdgSe(null);
//		    	lm01VO.setExmntVal(null);
//		    	lm01VO.setExmntDt(null);
//		    	lm01VO.setLabelCd(null);
//		    	lm01VO.setLabelReqIdx(null);
//			}
//		}
    	model.addAttribute("lm01VO", lm01VO);
        return "/lm/lm0101A";
    }
    /**
	 * 표시사항관리
	 * @return "/lm/lm0101C"
	 * @exception Exception
	 */
    @RequestMapping("lm/lm0101C.hdwp")
    public String lm0101C(Model model, LM01VO lm01VO) throws Exception {
    	//디테일 정보 select
    	model.addAttribute("lm01VO", lm01VO);
        return "/lm/lm0101C";
    }
    /**
	 * 표시사항마스터등록
	 *
	 * @param LM01VO
	 * @return int
	 * @throws Exception
	 * @retrun int
	*/
	@RequestMapping(value="lm/insertLmLabelMst.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int insertLmLabelMst(HttpServletRequest request, @RequestBody LM01VO lm01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(lm01VO);
		return lm01Service.insertLmLabelMst(egovMap);
	}
	/**
	 * 표시사항마스터조회
	 * @return List<LM01VO>
	 * @exception Exception
	 */
    @RequestMapping("lm/selectLableMstList.hdwp")
    @ResponseBody
    public List<LM01VO> selectLableMstList(HttpServletRequest request, LM01VO lm01VO) throws Exception {
    	EgovMap egovMap = CommonUtil.voToEgovMap(lm01VO);
        return lm01Service.selectLableMstList(egovMap);
    }
    /**
	 * 표시사항마스터조회
	 * @return List<LM01VO>
	 * @exception Exception
	 */
    @RequestMapping("lm/selectLableDtlList.hdwp")
    @ResponseBody
    public List<LM01VO> selectLableDtlList(HttpServletRequest request, LM01VO lm01VO) throws Exception {
    	EgovMap egovMap = CommonUtil.voToEgovMap(lm01VO);
        return lm01Service.selectLableDtlList(egovMap);
    }
    /**
   	 * 표시사항상세등록
   	 *
   	 * @param LM01VO
   	 * @return int
   	 * @throws Exception
   	 * @retrun int
   	*/
   	@RequestMapping("lm/lmLabelDtlsave.hdwp")
   	@ResponseBody
   	public int lmLabelDtlsave(HttpServletRequest request, LM01VO lm01VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(lm01VO);
   		return lm01Service.lmLabelDtlsave(egovMap);
   	}
   	/**
	 * 표시사항마스터콤보조회
	 * @return List<LM01VO>
	 * @exception Exception
	 */
    @RequestMapping("lm/selectLabelCdCombo.hdwp")
    @ResponseBody
    public List<LM01VO> selectLabelCdCombo(HttpServletRequest request, LM01VO lm01VO) throws Exception {
    	EgovMap egovMap = CommonUtil.voToEgovMap(lm01VO);
        return lm01Service.selectLabelCdCombo(egovMap);
    }
    /**
	 * 표시사항의뢰상세리스트조회
	 * @return List<LM01VO>
	 * @exception Exception
	 */
    @RequestMapping(value="lm/selectLmLabelReqDtlList.hdwp", method=RequestMethod.POST)
    @ResponseBody
    public List<LM01VO> selectLmLabelReqDtlList(HttpServletRequest request, @RequestBody LM01VO lm01VO) throws Exception {
    	EgovMap egovMap = CommonUtil.voToEgovMap(lm01VO);
        return lm01Service.selectLmLabelReqDtlList(egovMap);
    }
    /**
	 * 표시사항상세리스트조회
	 * @return List<LM01VO>
	 * @exception Exception
	 */
    @RequestMapping(value="lm/selectLmLabelDtlList.hdwp", method=RequestMethod.POST)
    @ResponseBody
    public List<LM01VO> selectLmLabelDtlList(HttpServletRequest request, @RequestBody LM01VO lm01VO) throws Exception {
    	EgovMap egovMap = CommonUtil.voToEgovMap(lm01VO);
        return lm01Service.selectLmLabelDtlList(egovMap);
    }
    /**
  	 * 표시사항상세의뢰, 상세 전체등록
  	 *
  	 * @param LM01VO
  	 * @return int
  	 * @throws Exception
  	 * @retrun int
  	*/
  	@RequestMapping(value="lm/lm0101ASave.hdwp", method=RequestMethod.POST)
  	@ResponseBody
  	public int lm0101ASave(HttpServletRequest request, @RequestBody LM01VO lm01VO) throws Exception {
  		EgovMap egovMap = CommonUtil.voToEgovMap(lm01VO);
  		return lm01Service.lm0101ASave(egovMap);
  	}
  	/**
  	 * 표시사항상세의뢰 검토자 등록
  	 *
  	 * @param LM01VO
  	 * @return int
  	 * @throws Exception
  	 * @retrun int
  	*/
  	@RequestMapping("lm/lmExmntIdSave.hdwp")
  	@ResponseBody
  	public int updateLmExmntId(HttpServletRequest request, LM01VO lm01VO) throws Exception {
  		EgovMap egovMap = CommonUtil.voToEgovMap(lm01VO);
  		return lm01Service.updateLmExmntId(egovMap);
  	}

  	/**
  	 * 표시사항상세의뢰 의뢰자 등록
  	 *
  	 * @param LM01VO
  	 * @return int
  	 * @throws Exception
  	 * @retrun int
  	*/
  	@RequestMapping("lm/reqUserIdSave.hdwp")
  	@ResponseBody
  	public int reqUserIdSave(HttpServletRequest request, LM01VO lm01VO) throws Exception {
  		EgovMap egovMap = CommonUtil.voToEgovMap(lm01VO);
  		return lm01Service.reqUserIdSave(egovMap);
  	}


  	/**
	 * 표시사항 결재 상세 조회
	 * @return List<LM01VO>
	 * @exception Exception
	 */
    @RequestMapping(value="lm/selectLmLabelAppr.hdwp")
    @ResponseBody
    public LM01VO selectLmLabelAppr(HttpServletRequest request, LM01VO lm01VO) throws Exception {
    	EgovMap egovMap = CommonUtil.voToEgovMap(lm01VO);
        return lm01Service.selectLmLabelAppr(egovMap);
    }
  	 /**
	 * 표시사항 결재 항목상세 조회
	 * @return List<LM01VO>
	 * @exception Exception
	 */
    @RequestMapping(value="ap/lm/selectLmLabelReqDtlListAppr.hdwp", method=RequestMethod.POST)
    @ResponseBody
    public List<LM01VO> selectLmLabelReqDtlListAppr(HttpServletRequest request, @RequestBody LM01VO lm01VO) throws Exception {
    	EgovMap egovMap = CommonUtil.voToEgovMap(lm01VO);
        return lm01Service.selectLmLabelReqDtlListAppr(egovMap);
    }
    /**
	 * 식약처 유형 선택 팝업 화면 이동
	 * @return "/lm/pop/lm0101P"
	 * @exception Exception
	 */
    @RequestMapping("lm/lm0101P.hdwp")
    public String lm0101P(Model model, LM01VO lm01VO) throws Exception {
    	model.addAttribute("lm01VO", lm01VO);
        return "/lm/pop/lm0101P";
    }

    /**
	 * 표시사항정보 그리드 첨부파일 팝업
	 * @return "/lm/lm0101FP"
	 * @exception Exception
	 */
    @RequestMapping("lm/pop/lm0101FP.hdwp")
    public String lm0101FP(Model model, LM01VO lm01VO) throws Exception {
    	model.addAttribute("lm01VO", lm01VO);
        return "/lm/pop/lm0101FP";
    }

    /**
	 * 유형 대분류(식약처, 자사)
	 * @param CodeVO
	 * @throws Exception
	 * @retrun List<CodeVO>
	 */
	@RequestMapping(value="lm/selectListPrdBigOrder.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public List<CodeVO> selectListPrdBigOrder(CodeVO codeVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(codeVO);
		return lm01Service.selectListPrdBigOrder(map);
	}
    /**
	 * @Method selectListAnalysis
	 * @Date 2016. 5. 30.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 식약처유형 선택 목록
	 * @return List<EgovMap>
	 */
	@RequestMapping("lm/selectListKaPrdlstSe.hdwp")
	@ResponseBody
	public List<EgovMap> selectListKaPrdlstSe(HttpServletRequest request, @RequestParam HashMap<String, Object> map) throws Exception {
		EgovMap param = new EgovMap();
		param.putAll(map);
    	return lm01Service.selectListKaPrdlstSe(param);
	}

	@RequestMapping("lm/selectListKdPrdlstSe.hdwp")
	@ResponseBody
	public List<EgovMap> selectListKdPrdlstSe(HttpServletRequest request, @RequestParam HashMap<String, Object> map) throws Exception {
		EgovMap param = new EgovMap();
		param.putAll(map);
    	return lm01Service.selectListKdPrdlstSe(param);
	}
	/**
	 * 표시사항리스트 정렬순서 저장
	 * @param LM01VO
	 * @throws Exception
	 * @retrun int
	 */
	@RequestMapping(value="lm/updateLabelOrderLst.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int updateLabelOrderLst(@RequestBody LM01VO lm01VO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(lm01VO);
		return lm01Service.updateLabelOrderLst(map);
	}

	 /**
	 * 표시사항 결과 화면 이동
	 * @return "/lm/lm0101R"
	 * @exception Exception
	 */
    @RequestMapping("lm/lm0101R.hdwp")
    public String lm0101R(Model model, LM01VO lm01VO) throws Exception {
    	model.addAttribute("lm01VO", lm01VO);
        return "/lm/lm0101R";
    }

    /**
  	 *  표시검토현황 및 결과  상세 전체등록
  	 *
  	 * @param LM01VO
  	 * @return int
  	 * @throws Exception
  	 * @retrun int
  	*/
  	@RequestMapping(value="lm/lm0101RSave.hdwp", method=RequestMethod.POST)
  	@ResponseBody
  	public int lm0101RSave(HttpServletRequest request, @RequestBody LM01VO lm01VO) throws Exception {
  		EgovMap egovMap = CommonUtil.voToEgovMap(lm01VO);
  		return lm01Service.lm0101RSave(egovMap);
  	}

	@RequestMapping("lm/pop/fileUpload.hdwp")
	@ResponseBody
	public EgovFormBasedFileVO fileUpload(MultipartHttpServletRequest request, Model model, @RequestParam HashMap<String, Object> param) {
		EgovFormBasedFileVO fileVo = new EgovFormBasedFileVO();
		try {
			fileVo = cm02Service.fileUpload(request, param);

		} catch (Exception e) {
			System.out.println(e.getMessage());
			e.printStackTrace();
		}

		return fileVo;
	}

  	/**
	 * 파일관리 다운로드
	 *
	 * @throws Exception
	 */
	@RequestMapping("lm/pop/downLoadFile.hdwp")
	public void fileDownLoad(HttpServletRequest request, HttpServletResponse response, Model model, EgovFormBasedFileVO fileVO) throws Exception{
		if(fileVO != null){
			String stordFilePath = EgovProperties.getProperty("Globals.fileStorePath");
			String fileFullPath = "";
			if(fileVO.getFileMask() != null){
				fileFullPath= stordFilePath+fileVO.getFileMask();
			}else{

				EgovMap map = CommonUtil.voToEgovMap(fileVO);
				EgovFormBasedFileVO serverFile = cm02Service.selectFile(map);
				fileFullPath = (stordFilePath+serverFile.getFileMask());
				fileVO.setFileNm(serverFile.getFileNm());
			}
			File uFile = new File(EgovWebUtil.filePathBlackList(fileFullPath));
			boolean fileCheck = true;
			if (!uFile.exists()) {
				fileCheck = false;
			}

			if (!uFile.isFile()) {
				fileCheck = false;
			}

			long fSize = uFile.length();
			String mimetype = "application/octet-stream";
			response.setContentType(mimetype);

			if(fileCheck && fSize > 0){
				setDisposition(fileVO.getFileNm(), request, response);
				BufferedInputStream in = null;
				BufferedOutputStream out = null;

				try {
					in = new BufferedInputStream(new FileInputStream(uFile));
					out = new BufferedOutputStream(response.getOutputStream());

					FileCopyUtils.copy(in, out);
					out.flush();
				} catch (IOException ex) {
					// 다음 Exception 무시 처리
					// Connection reset by peer: socket write error
					EgovBasicLogger.ignore("IO Exception", ex);
				} finally {
					EgovResourceCloseHelper.close(in, out);
				}

			}else{
				setDisposition("empty.txt", request, response);
			}

		}
	}

	/**
	 * Disposition 지정하기.
	 *
	 * @param filename
	 * @param request
	 * @param response
	 * @throws Exception
	 */
	private void setDisposition(String filename, HttpServletRequest request, HttpServletResponse response) throws Exception {
		String browser = getBrowser(request);

		String dispositionPrefix = "attachment; filename=";
		String encodedFilename = null;

		if (browser.equals("MSIE")) {
			encodedFilename = URLEncoder.encode(filename, "UTF-8").replaceAll("\\+", "%20");
		} else if (browser.equals("Trident")) { // IE11 문자열 깨짐 방지
			encodedFilename = URLEncoder.encode(filename, "UTF-8").replaceAll("\\+", "%20");
		} else if (browser.equals("Firefox")) {
			encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";
		} else if (browser.equals("Opera")) {
			encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";
		} else if (browser.equals("Chrome")) {
			StringBuffer sb = new StringBuffer();
			for (int i = 0; i < filename.length(); i++) {
				char c = filename.charAt(i);
				if (c > '~') {
					sb.append(URLEncoder.encode("" + c, "UTF-8"));
				} else {
					sb.append(c);
				}
			}
			encodedFilename = sb.toString();
		} else {
			throw new IOException("Not supported browser");
		}
		response.setHeader("Content-Disposition", dispositionPrefix + encodedFilename);

		if ("Opera".equals(browser)) {
			response.setContentType("application/octet-stream;charset=UTF-8");
		}
	}

	/**
	 * 브라우저 구분 얻기.
	 *
	 * @param request
	 * @return
	 */
	private String getBrowser(HttpServletRequest request) {
		String header = request.getHeader("User-Agent");
		if (header.indexOf("MSIE") > -1) {
			return "MSIE";
		} else if (header.indexOf("Trident") > -1) { // IE11 문자열 깨짐 방지
			return "Trident";
		} else if (header.indexOf("Chrome") > -1) {
			return "Chrome";
		} else if (header.indexOf("Opera") > -1) {
			return "Opera";
		}
		return "Firefox";
	}
}
