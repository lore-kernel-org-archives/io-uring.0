Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255004;
	b=n/YcsPMe8r+cltw6chpPYxNwUSvjk2cqRppVYAVzdm9Ci/oJd5hgdiUCPfiGrWSsOvfc
	 thjt2vUq+th/FEYBjJwimCNI2jKNLKM8iNFanl1wVmHphmMG6cYDGBm0DdLq2fnGBWPIP
	 S+lmGgtpt/wh96EnmMsTLOyvaa02wjyGOKHLCj5Zswhdjt8EN6hdkTqa+TBvmAeGAGq5I
	 P6sZEA9VETcSDPLCtLGSzZ1Hnrgne8jcqAB25CAzykJFwRqKSas1z4gIR+jSJc1zq5Jwh
	 SUyxKs8pkhzd6NN/mQ5fkK4ANoYqojDZzcWd8/CRj6XLLByN8NA0bxxmJkaUzEKxdfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UORSrljN3ZybcXT6OEtbD9MuwXWE4z7BPvw+HqsL71o=;
	b=DPe8pPVM9Tb87VZROpWxPhM0MrMsFsq6xf/6bTmZRfER3FGQy/Ud8yVQ8/dXlbOZc/Mo
	 oS3LPTyRdi0+B90U46nlQfGbMmthN0PwmjlSO1YCDMT4YhaMGqj19gZ2wj0WTLBZrmV9L
	 NybSwwJq7WbwUn8eVopxqJwWZVUcfE1SQaLDXiadgFne89i4XUhczzVcosMBc8AqtExyH
	 25pEyLLEttr5sQSU++/p54EJMWMMr2lC0G6XktXXfY8QY/zy8BfGJfIiaQQnDPtDywr2J
	 hd47zwtosV5KrPhqDXPXhSgnuwULIce1o1NC9H02IL5bjlAl8GnboyYWC9apO6tXrYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=mgbhl34x;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE54E606A31F
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE54E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=mgbhl34x
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-5863053fbfdso2368119b6e.1
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:16:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798255003; x=1798859803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UORSrljN3ZybcXT6OEtbD9MuwXWE4z7BPvw+HqsL71o=;
        b=mgbhl34xcrmrhQ+RoAINSxLVhzQRO67Za3mBPth5ifmV8VQJ/LtFYJpBepRDCrCdFc
         xd5x00bL9Z5GGLZc9g9B/ji0P6LWQAygMyxG7Tij79u3FqNdZ8RMPzj8YVwrRngCBGiC
         2d/+ypxjm+3/1kvQ6mntf35Wi0Oa3FJXqaXbuqSf+QE7XryUwy4ZTaXQw5hFXiTGgDAN
         t2+2rEYGGK6joxFgu7RRJt2buHYCuPzp96fQIts4h+rYUFKNXdXS3X6smSmMCFsavoIp
         M1tRAtp1+uuGQ+a7f9C7CElhXfs6ry05YMelfAnwLWWPptM0MytwqrC/2EyCbaFkp4nr
         2t/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255003; x=1798859803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UORSrljN3ZybcXT6OEtbD9MuwXWE4z7BPvw+HqsL71o=;
        b=RW0GZRCl6trjZPUze4iWsswA0J7s5wjn5FFZasMBVmstEwMrbcklLAf4nSyuyKozS/
         DiBED7arNpgUhMI00dUZ0JJdq02qFdtGwV3tzcvMdBNbaGN8VPCTjc/2pOW6pwyOAII7
         M68zSWQM40yQkUqydtpt8T7DXHR297rxD0cYy6aWNFTCTA8s7P7FLwDlhzvuXSUrDqF6
         C+dpHEM0ZpZDJntqOMx+NrxeVcv1vueiHLwwnLXGXs4qgHVUH3SMZBCC2HwDfS94IPCZ
         SbvseSEuf2mC0dpgnWklnH3H0tmcB1SSj0ql5dVEdchayLvj00Vog39O6/rWDt0I5fYu
         usMw==
X-Gm-Message-State: AB4q+uGibu9Aep7QVRS025glJwQsdNLr8KUPen0KwSad6FEPG0Zdri9Q
	HPb9sMs85sUTBhO+DXGj50xnqkWQyna58gUNJlOY1/E5p9OYYHHkUXJEPJwWYnQawClWBD5NjQE
	NdyiET2Y=
X-Gm-Gg: AZFdTZcxmbn3zjTyCAPkBt8p7mf1BpFJuss2fNaIT+MGvhlRsKNf2/VOQ2DyvBcShqi
	9/gcMKiTfyHQBcc7PpwHbogFqlWRS8CkhXAHvH2r70UstmOLG1908E2WQsZPmSy+LrCi2AVB1aw
	UnjCSQwMhvGCXUZmCoxrJrbJ3qjBT3QSm9D1+Wi2ggWFKOJNsLZsf3TszcRY97oYNgEtBePi8pC
	rAB+aMNjdSUpyew/gcH778vvC+HbrzWtp9d7e+S6Xa4cD4MzIdshl+AiBGu7qBqqtnpbFi9Choz
	ZYh8PEqmCXDHHe1NmrRkfyCpQJ+V9SAD0WKmzlvivim40LIpM1iH7COrg0TiVsqluvX2GErjub9
	CqrHDkKt39u08+N+HI9S9ijOuwOR1vYzyM7rXfLt7vH1D6ZMnA3X6nRs64aOOIlqjeyGHyVyqr6
	9aA2K+qaOz3nQtWFAJZy3m/J8qAJhkJCOSOFsT6O0oQ3vH9GloKmrcPtfWzg/mgUNUH4MCyB7yZ
	ZGG9qiiPiT40cRV7V3CaiPEf8KVTC5MUZFcpRMj+I6qXeZ6T1IzHtulwLEuzKQZFDxwwQ3WP7/s
	N3fs2Sa5Fub7IXsiDAC7hK3duky4a9FGAab/lFpnNefnUk7egravypdDTyqUgacfsyE52pvbwQJ
	5CeN3pW++ppTA1OLqi4gy4iI3lWuUP1o7Waqbhgwz2oJPhI+T24nJnJS0zGrD3JHBproba62tDe
	NIcsM=
X-Received: by 2002:a05:6808:17a4:b0:587:5249:5900 with SMTP id 5614622812f47-5899cdbd1b1mr12408953b6e.36.1798255002852;
        Fri, 25 Dec 2026 19:16:42 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm15222319b6e.11.2026.12.25.19.16.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:42 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 1/4] io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
Date: Sat, 26 Dec 2026 03:16:35 +0000
Message-ID: <20261226031638.3146773-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031638.3146773-1-axboe@kernel.dk>
References: <20261226031638.3146773-1-axboe@kernel.dk>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

Commit d7b3d59c8d1e1db3ab5461d81f86dbf4f1dae075 upstream.

The io-wq CPU hotplug callbacks set a CPU in wq->cpu_mask when it comes
online and clear it when it goes offline, if the io-wq has a worker at
that time. Since commit 0659e44ce739 ("io_uring/io-wq: apply the current
cpuset to new workers"), that mask is the affinity registered with
IORING_REGISTER_IOWQ_AFF, or all possible CPUs. So CPU hotplug changes
the affinity:

- A CPU that comes online is added to the registered mask. With CPUs
  0-1 registered, after CPU 3 goes offline and online, a new worker has
  Cpus_allowed_list 0-1,3. Suspend to RAM does this to every non-boot
  CPU.

- A CPU that goes offline while the io-wq has a worker, and comes back
  when it has none, is left out of the mask, registered or not.

The callbacks date from when io-wq had one mask per NUMA node, started
from cpumask_of_node(). The mask now starts from cpu_possible_mask and
needs no update on hotplug. Remove the callbacks.

Fixes: 0e03496d1967 ("io-wq: use private CPU mask")
Cc: stable@vger.kernel.org # 6.6.x: 0659e44ce739: io_uring/io-wq: apply the current cpuset to new workers
Cc: stable@vger.kernel.org # v6.4+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261205104926.1213768-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io-wq.c | 68 ------------------------------------------------
 1 file changed, 68 deletions(-)

diff --git a/io_uring/io-wq.c b/io_uring/io-wq.c
index ee0506b8de42..ee46d747cf95 100644
--- a/io_uring/io-wq.c
+++ b/io_uring/io-wq.c
@@ -12,7 +12,6 @@
 #include <linux/percpu.h>
 #include <linux/slab.h>
 #include <linux/rculist_nulls.h>
-#include <linux/cpu.h>
 #include <linux/cpuset.h>
 #include <linux/task_work.h>
 #include <linux/audit.h>
@@ -109,8 +108,6 @@ struct io_wq {
 	atomic_t worker_refs;
 	struct completion worker_done;
 
-	struct hlist_node cpuhp_node;
-
 	struct task_struct *task;
 
 	struct io_wq_acct acct[IO_WQ_ACCT_NR];
@@ -128,8 +125,6 @@ struct io_wq {
 	cpumask_var_t cpu_mask;
 };
 
-static enum cpuhp_state io_wq_online;
-
 struct io_cb_cancel_data {
 	work_cancel_fn *fn;
 	void *data;
@@ -1323,12 +1318,6 @@ struct io_wq *io_wq_create(unsigned bounded, struct io_wq_data *data)
 	wq->task = get_task_struct(data->task);
 	atomic_set(&wq->worker_refs, 1);
 	init_completion(&wq->worker_done);
-	ret = cpuhp_state_add_instance_nocalls(io_wq_online, &wq->cpuhp_node);
-	if (ret) {
-		put_task_struct(wq->task);
-		goto err;
-	}
-
 	return wq;
 err:
 	io_wq_put_hash(data->hash);
@@ -1408,7 +1397,6 @@ static void io_wq_destroy(struct io_wq *wq)
 		.cancel_all	= true,
 	};
 
-	cpuhp_state_remove_instance_nocalls(io_wq_online, &wq->cpuhp_node);
 	io_wq_cancel_pending_work(wq, &match);
 	free_cpumask_var(wq->cpu_mask);
 	io_wq_put_hash(wq->hash);
@@ -1423,49 +1411,6 @@ void io_wq_put_and_exit(struct io_wq *wq)
 	io_wq_destroy(wq);
 }
 
-struct online_data {
-	unsigned int cpu;
-	bool online;
-};
-
-static bool io_wq_worker_affinity(struct io_worker *worker, void *data)
-{
-	struct online_data *od = data;
-
-	if (od->online)
-		cpumask_set_cpu(od->cpu, worker->wq->cpu_mask);
-	else
-		cpumask_clear_cpu(od->cpu, worker->wq->cpu_mask);
-	return false;
-}
-
-static int __io_wq_cpu_online(struct io_wq *wq, unsigned int cpu, bool online)
-{
-	struct online_data od = {
-		.cpu = cpu,
-		.online = online
-	};
-
-	rcu_read_lock();
-	io_wq_for_each_worker(wq, io_wq_worker_affinity, &od);
-	rcu_read_unlock();
-	return 0;
-}
-
-static int io_wq_cpu_online(unsigned int cpu, struct hlist_node *node)
-{
-	struct io_wq *wq = hlist_entry_safe(node, struct io_wq, cpuhp_node);
-
-	return __io_wq_cpu_online(wq, cpu, true);
-}
-
-static int io_wq_cpu_offline(unsigned int cpu, struct hlist_node *node)
-{
-	struct io_wq *wq = hlist_entry_safe(node, struct io_wq, cpuhp_node);
-
-	return __io_wq_cpu_online(wq, cpu, false);
-}
-
 int io_wq_cpu_affinity(struct io_uring_task *tctx, cpumask_var_t mask)
 {
 	cpumask_var_t allowed_mask;
@@ -1532,16 +1477,3 @@ int io_wq_max_workers(struct io_wq *wq, int *new_count)
 
 	return 0;
 }
-
-static __init int io_wq_init(void)
-{
-	int ret;
-
-	ret = cpuhp_setup_state_multi(CPUHP_AP_ONLINE_DYN, "io-wq/online",
-					io_wq_cpu_online, io_wq_cpu_offline);
-	if (ret < 0)
-		return ret;
-	io_wq_online = ret;
-	return 0;
-}
-subsys_initcall(io_wq_init);
-- 
2.55.0

